# McDonnell Douglas MD-11 MCDU
# Copyright (c) 2026 Josh Davidson (Octal450)

var Fpln = {
	new: func(n) {
		var m = {parents: [Fpln]};
		
		m.id = n;
		
		m.Display = {
			arrow: 1,
			
			CFont: [FONT.small, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			CLTranslate: [-2, -2, -2, -2, -2, -2],
			CTranslate: [-2, -2, -2, -2, -2, -2],
			C1L: "",
			C1: "",
			C2L: "",
			C2: "",
			C3L: "",
			C3: "",
			C4L: "",
			C4: "",
			C5L: "",
			C5: "",
			C6L: "",
			C6: "",
			
			LFont: [FONT.large, FONT.large, FONT.large, FONT.large, FONT.large, FONT.large],
			L1L: "",
			L1: "",
			L2L: "",
			L2: "",
			L3L: "",
			L3: "",
			L4L: "",
			L4: "",
			L5L: "",
			L5: "",
			L6L: "",
			L6: "",
			
			LBFont: [FONT.large, FONT.large, FONT.large, FONT.large, FONT.large, FONT.large],
			LBTranslate: [0, 0, 0, 0, 0, 0],
			L1B: "",
			L2B: "",
			L3B: "",
			L4B: "",
			L5B: "",
			L6B: "",
			
			pageNum: "",
			
			RFont: [FONT.small, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			R1L: "",
			R1: "",
			R2L: "",
			R2: "",
			R3L: "",
			R3: "",
			R4L: "",
			R4: "",
			R5L: "",
			R5: "",
			R6L: "",
			R6: "",
			
			RBFont: [FONT.small, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			RBTranslate: [-6, -6, -6, -6, -6, -6],
			R1B: "",
			R2B: "",
			R3B: "",
			R4B: "",
			R5B: "",
			R6B: "",
			
			scrollD: 0,
			scrollU: 0,
			
			title: "ACT F-PLN",
			titleSmall: "",
			titleSmallTranslate: 0,
			titleTranslate: -1,
		};
		
		m.group = "fmc";
		m.name = "fpln";
		m.nextPage = "handled";
		m.scratchpad = "";
		m.scratchpadSize = 0;
		m.scratchpadState = 0;
		
		m.Value = {
			altPrefix: "",
			gotPlan: 0,
			index: 0,
			indexStart: 0,
			indexStartCalc: 0,
			list: [nil, nil, nil, nil, nil, nil],
			page: 0,
			result: 0,
			size: 0,
			sourceList: nil,
			wpIndex: 0,
		};
		
		return m;
	},
	setup: func() {
		if (unit[me.id].lastFmcPage != "duplicateWp" and unit[me.id].lastFmcPage != "latRev" and unit[me.id].lastFmcPage != "vertRev") {
			me.Value.indexStart = 0;
			me.Value.page = 0;
		}
	},
	exit: func() {
	},
	loop: func() {
		if (me.Value.page) {
			me.Display.C1L = "DIST";
			me.Display.pageNum = "2/2";
			me.Display.R1L = "gC   WIND  ";
		} else {
			if (fms.Internal.phase == 0) {
				me.Display.C1L = " ETE";
			} else {
				me.Display.C1L = " ETO";
			}
			me.Display.pageNum = "1/2";
			me.Display.R1L = "SPD   ALT ";
		}
		
		me.Value.sourceList = fms.FPList.combinedList[0];
		me.Value.size = me.Value.sourceList.size();
		
		if (me.Value.size <= 6) { # No scrolling if the list is too short
			me.Display.scrollD = 0;
			me.Display.scrollU = 0;
			me.Value.indexStart = 0;
		} else {
			me.Display.scrollD = 1;
			me.Display.scrollU = 1;
		}
		
		for (var i = 0; i < 6; i += 1) {
			me.Value.index = i + me.Value.indexStart;
			if (me.Value.index >= me.Value.size) me.Value.index = me.Value.index - me.Value.size;
			
			if (i < me.Value.size) {
				me.Value.list[i] = me.Value.sourceList.vector[me.Value.index];
			} else {
				me.Value.list[i] = nil;
			}
			
			if (me.Value.list[i] != nil) {
				if (me.Value.list[i].type == "static") {
					me.Display["L" ~ (i + 1) ~ "L"] = "";
					me.Display["L" ~ (i + 1)] = me.Value.list[i].text;
					
					if (i > 0) { # C1L is fixed
						me.Display["C" ~ (i + 1) ~ "L"] = "";
					}
					
					me.Display["C" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1) ~ "B"] = "";
				} else if (me.Value.list[i].wp.id == "DISCONTINUITY") {
					me.Display["L" ~ (i + 1) ~ "L"] = "";
					me.Display["L" ~ (i + 1)] = "---F-PLN DISCONTINUITY--";
					
					if (i > 0) { # C1L is fixed
						me.Display["C" ~ (i + 1) ~ "L"] = "";
					}
					
					me.Display["C" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1) ~ "B"] = "";
				} else {
					me.Value.wpIndex = me.Value.sourceList.index(me.Value.list[i]);
					if (me.Value.wpIndex == 0 and i == 0) { # FROM only shows when L1 = FROM
						me.Display["L" ~ (i + 1) ~ "L"] = " FROM";
					} else if (me.Value.list[i].wp.wp_parent != nil) {
						me.Display["L" ~ (i + 1) ~ "L"] = " " ~ me.Value.list[i].wp.wp_parent;
					} else {
						me.Display["L" ~ (i + 1) ~ "L"] = "";
					}
					
					if (i > 0) { # C1L is fixed
						if (me.Value.page and me.Value.wpIndex != 0 and me.Value.list[i - 1].type == "wp") { # Make sure i - 1 is a wp
							if (me.Value.list[i - 1].wp.id != "DISCONTINUITY") { # i - 1 is safe as this doesn't run for i = 0
								me.Display["C" ~ (i + 1) ~ "L"] = sprintf("%4d", math.round(me.Value.list[i].wp.leg_distance));
							} else {
								me.Display["C" ~ (i + 1) ~ "L"] = "";
							}
						} else {
							me.Display["C" ~ (i + 1) ~ "L"] = "";
						}
					}
					
					me.Display["L" ~ (i + 1)] = me.Value.list[i].wp.id;
					
					if (me.Value.page) {
						me.Display["C" ~ (i + 1)] = "";
						me.Display["R" ~ (i + 1)] = "-- ---g/---";
						me.Display.CFont[i] = FONT.large;
						me.Display.RFont[i] = FONT.large;
					} else {
						if (fms.Internal.phase == 0) {
							if (me.Value.wpIndex == 0) { # FROM only
								me.Display["C" ~ (i + 1)] = "0000";
								me.Display.CFont[i] = FONT.large;
							} else {
								me.Display["C" ~ (i + 1)] = "----";
								me.Display.CFont[i] = FONT.large;
							}
						} else {
							me.Display["C" ~ (i + 1)] = "----";
							me.Display.CFont[i] = FONT.large;
						}
						
						if (me.Value.list[i].wp.speed_cstr_type == nil) {
							me.Display["R" ~ (i + 1) ~ "B"] = "---/";
							me.Display.RBFont[i] = FONT.large;
						} else if (i > 0 and me.Value.wpIndex > 0 and me.Value.list[i - 1].wp.speed_cstr_type != nil and
						me.Value.list[i].wp.speed_cstr == me.Value.list[i - 1].wp.speed_cstr and me.Value.list[i].wp.speed_cstr_type == me.Value.list[i - 1].wp.speed_cstr_type) {
							me.Display["R" ~ (i + 1) ~ "B"] = "\" /";
							me.Display.RBFont[i] = FONT.large;
						} else {
							me.Display["R" ~ (i + 1) ~ "B"] = sprintf("%d", me.Value.list[i].wp.speed_cstr) ~ "/";
							if (me.Value.list[i].wp.speed_cstr_type == "computed" or me.Value.list[i].wp.speed_cstr_type == "computed-mach") {
								me.Display.RBFont[i] = FONT.small;
							} else {
								me.Display.RBFont[i] = FONT.large;
							}
						}
						
						if (me.Value.list[i].wp.alt_cstr_type == nil) {
							me.Display["R" ~ (i + 1)] = "-----";
							me.Display.RFont[i] = FONT.large;
						} else if (i > 0 and me.Value.wpIndex > 0 and me.Value.list[i - 1].wp.alt_cstr_type != nil and
						me.Value.list[i].wp.alt_cstr == me.Value.list[i - 1].wp.alt_cstr and me.Value.list[i].wp.alt_cstr_type == me.Value.list[i - 1].wp.alt_cstr_type) {
							me.Display["R" ~ (i + 1)] = "\"  ";
							me.Display.RFont[i] = FONT.large;
						} else {
							if (me.Value.list[i].wp.alt_cstr_type == "above") {
								me.Value.altPrefix = "+";
							} else if (me.Value.list[i].wp.alt_cstr_type == "below") {
								me.Value.altPrefix = "-";
							} else {
								me.Value.altPrefix = "";
							}
							
							# Temporary, until sufficient logic exists to determine which waypoints are climb and descent
							if (fms.Internal.phase < 3 and me.Value.list[i].wp.alt_cstr >= fms.flightData.climbTransAlt) { # Climb FL
								me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ "FL" ~ sprintf("%03d", math.round(me.Value.list[i].wp.alt_cstr / 100));
							} else if (fms.Internal.phase >= 3 and me.Value.list[i].wp.alt_cstr >= fms.flightData.descentTransAlt) { # Descent FL
								me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ "FL" ~ sprintf("%03d", math.round(me.Value.list[i].wp.alt_cstr / 100));
							} else { # Altitude
								me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ sprintf("%d", me.Value.list[i].wp.alt_cstr);
							}
							
							if (me.Value.list[i].wp.alt_cstr_type == "computed") {
								me.Display.RFont[i] = FONT.small;
							} else {
								me.Display.RFont[i] = FONT.large;
							}
						}
					}
				}
			} else {
				me.Display["L" ~ (i + 1) ~ "L"] = "";
				me.Display["L" ~ (i + 1)] = "";
				me.Display["C" ~ (i + 1)] = "";
				me.Display["R" ~ (i + 1)] = "";
				me.Display["R" ~ (i + 1) ~ "B"] = "";
			}
		}
	},
	latRev: func(i) {
		if (me.Value.list[i] != nil) {
			if (me.Value.list[i].type == "wp") {
				me.Value.gotPlan = me.Value.list[i].plan;
				
				if (me.scratchpadState == 2) {
					if (me.Value.list[i].wp.index == 0) { # Can't replace FROM waypoint
						unit[me.id].setMessage("NOT ALLOWED");
					} else {
						me.scratchpadSize = size(me.scratchpad);
						
						if (me.scratchpadSize == 5) { # Fix
							me.Value.result = fms.FPController.insertWp(me.Value.gotPlan, me.Value.list[i].wp.index, "fix", me.scratchpad, me.id);
						} else if (me.scratchpadSize >= 1 and me.scratchpadSize <= 3) { # Navaid
							me.Value.result = fms.FPController.insertWp(me.Value.gotPlan, me.Value.list[i].wp.index, "navaid", me.scratchpad, me.id);
						} else if (me.scratchpadSize == 4) { # Airport
							me.Value.result = fms.FPController.insertWp(me.Value.gotPlan, me.Value.list[i].wp.index, "airport", me.scratchpad, me.id);
						} else {
							unit[me.id].setMessage("FORMAT ERROR");
							return;
						}
						
						if (me.Value.result == 2) {
							unit[me.id].scratchpadClear();
							unit[me.id].setPage("duplicateWp");
						} else if (me.Value.result == 1) {
							unit[me.id].setMessage("NOT IN DATA BASE");
						} else {
							unit[me.id].scratchpadClear();
						}
					}
				} else if (me.scratchpadState == 0) {
					if (me.Value.list[i].wp.index == 0) { # Can't remove the FROM waypoint
						unit[me.id].setMessage("NOT ALLOWED");
					} else if (fms.FPController.plan[me.Value.gotPlan].getPlanSize() <= 2) { # Can't remove the only TO waypoint
						unit[me.id].setMessage("NOT ALLOWED");
					} else {
						fms.FPController.removeWp(me.Value.gotPlan, me.Value.list[i].wp.index);
						unit[me.id].scratchpadClear();
					}
				} else if (me.Value.list[i].wp.id != "DISCONTINUITY") {
					unit[me.id].Data.latRevInfo = fms.WpInfo.new(me.Value.gotPlan, me.Value.list[i].wp.index, me.Value.list[i].wp); # Prep Lat Rev page
					unit[me.id].setPage("latRev");
				} else {
					unit[me.id].setMessage("NOT ALLOWED");
				}
			} else {
				unit[me.id].setMessage("NOT ALLOWED");
			}
		} else {
			unit[me.id].setMessage("NOT ALLOWED");
		}
	},
	vertRev: func(i) {
		unit[me.id].setMessage("NOT ALLOWED");
	},
	arrowKey: func(d) { # With wraparound
		if (me.Value.size > 6) {
			me.Value.indexStartCalc = me.Value.indexStart + d;
			
			if (me.Value.indexStartCalc > me.Value.size - 1) me.Value.indexStart = 0;
			else if (me.Value.indexStartCalc < 0) me.Value.indexStart = me.Value.size - 1;
			else me.Value.indexStart = me.Value.indexStartCalc;
		} else {
			me.Value.indexStart = 0;
			unit[me.id].setMessage("NOT ALLOWED");
		}
	},
	nextPageKey: func() {
		me.Value.page = !me.Value.page;
	},
	softKey: func(k) {
		me.scratchpad = unit[me.id].scratchpad;
		me.scratchpadState = unit[me.id].scratchpadState();
		
		if (k == "l1") {
			me.latRev(0);
		} else if (k == "l2") {
			me.latRev(1);
		} else if (k == "l3") {
			me.latRev(2);
		} else if (k == "l4") {
			me.latRev(3);
		} else if (k == "l5") {
			me.latRev(4);
		} else if (k == "l6") {
			me.latRev(5);
		} else if (k == "r1") {
			me.vertRev(0);
		} else if (k == "r2") {
			me.vertRev(1);
		} else if (k == "r3") {
			me.vertRev(2);
		} else if (k == "r4") {
			me.vertRev(3);
		} else if (k == "r5") {
			me.vertRev(4);
		} else if (k == "r6") {
			me.vertRev(5);
		}
	},
};

var DirIntc = {
	new: func(n) {
		var m = {parents: [DirIntc]};
		
		m.id = n;
		
		m.Display = {
			arrow: 0,
			
			CFont: [FONT.large, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			CLTranslate: [-2, -2, -2, -2, -2, -2],
			CTranslate: [-2, -2, -2, -2, -2, -2],
			C1L: "",
			C1: "",
			C2L: "",
			C2: "",
			C3L: "",
			C3: "",
			C4L: "",
			C4: "",
			C5L: "",
			C5: "",
			C6L: "",
			C6: "",
			
			LFont: [FONT.large, FONT.large, FONT.large, FONT.large, FONT.large, FONT.large],
			L1L: " DIR TO",
			L1: "",
			L2L: "",
			L2: "",
			L3L: "",
			L3: "",
			L4L: "",
			L4: "",
			L5L: "",
			L5: "",
			L6L: "",
			L6: "",
			
			LBFont: [FONT.large, FONT.large, FONT.large, FONT.large, FONT.large, FONT.large],
			LBTranslate: [0, 0, 0, 0, 0, 0],
			L1B: "",
			L2B: "",
			L3B: "",
			L4B: "",
			L5B: "",
			L6B: "",
			
			pageNum: "",
			
			RFont: [FONT.large, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			R1L: "INTC FIX/CRS  ",
			R1: "",
			R2L: "",
			R2: "",
			R3L: "",
			R3: "",
			R4L: "",
			R4: "",
			R5L: "",
			R5: "",
			R6L: "",
			R6: "",
			
			RBFont: [FONT.small, FONT.small, FONT.small, FONT.small, FONT.small, FONT.small],
			RBTranslate: [-6, -6, -6, -6, -6, -6],
			R1B: "",
			R2B: "",
			R3B: "",
			R4B: "",
			R5B: "",
			R6B: "",
			
			scrollD: 0,
			scrollU: 0,
			
			title: "ACT F-PLN",
			titleSmall: "",
			titleSmallTranslate: 0,
			titleTranslate: -1,
		};
		
		m.group = "fmc";
		m.name = "dirIntc";
		m.nextPage = "";
		m.scratchpad = "";
		m.scratchpadSize = 0;
		m.scratchpadState = 0;
		
		m.Value = {
			altPrefix: "",
			gotPlan: 0,
			index: 0,
			indexStart: 0,
			indexStartCalc: 0,
			list: [nil, nil, nil, nil, nil, nil],
			selectedId: "",
			size: 0,
			sourceId: 0,
			sourceList: nil,
			temporarySourceId: 2,
			wpIndex: 0,
		};
		
		if (n == 1) m.Value.temporarySourceId = 3;
		
		return m;
	},
	setup: func() {
		if (unit[me.id].lastFmcPage != "duplicateWp") {
			me.Value.indexStart = 0;
		}
	},
	exit: func() {
		me.Value.selectedId = "";
		fms.FPController.clearTemporary(me.id); # Clear any temporary plan created on this page
	},
	loop: func() {
		if (fms.FPController.temporaryActive[me.id]) {
			me.Value.sourceId = me.Value.temporarySourceId;
		} else {
			me.Value.sourceId = 0;
		}
		
		me.Value.sourceList = fms.FPList.combinedList[me.Value.sourceId];
		me.Value.size = me.Value.sourceList.size();
		
		if (me.Value.size <= 6) { # No scrolling if the list is too short
			me.Display.scrollD = 0;
			me.Display.scrollU = 0;
			me.Value.indexStart = 0;
		} else {
			me.Display.scrollD = 1;
			me.Display.scrollU = 1;
		}
		
		if (me.Value.selectedId != "") {
			me.Display.L1 = "*" ~ me.Value.selectedId;
			me.Display.R1 = me.Value.selectedId ~ "/[ ]g ";
			me.Display.L2L = " WITH";
			me.Display.L2 = "*ABEAM POINTS";
			me.Display.C2 = "";
			me.Display.R2 = "";
		} else { # L2/C2/R2 are set in loop
			me.Display.L1 = "[     ]";
			me.Display.L2L = "";
			me.Display.R1 = "[     ]/[ ]g ";
		}
		
		for (var i = 1; i < 6; i += 1) { # Skip 0, line 1 is handled above
			me.Value.index = i + me.Value.indexStart;
			if (me.Value.index >= me.Value.size) me.Value.index = me.Value.index - me.Value.size;
			
			if (i < me.Value.size) {
				me.Value.list[i] = me.Value.sourceList.vector[me.Value.index];
			} else {
				me.Value.list[i] = nil;
			}
			
			if (i == 1 and me.Value.selectedId != "") {
				continue; # We handled it above
			} else if (me.Value.list[i] != nil) {
				if (me.Value.list[i].type == "static") {
					me.Display["L" ~ (i + 1)] = me.Value.list[i].text;
					me.Display["C" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1) ~ "B"] = "";
				} else if (me.Value.list[i].wp.id == "DISCONTINUITY") {
					me.Display["L" ~ (i + 1)] = "---F-PLN DISCONTINUITY--";
					me.Display["C" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1)] = "";
					me.Display["R" ~ (i + 1) ~ "B"] = "";
				} else {
					me.Value.wpIndex = me.Value.sourceList.index(me.Value.list[i]);
					me.Display["L" ~ (i + 1)] = me.Value.list[i].wp.id;
					
					if (fms.Internal.phase == 0) {
						if (me.Value.wpIndex == 0) { # FROM only
							me.Display["C" ~ (i + 1)] = "0000";
							me.Display.CFont[i] = FONT.large;
						} else {
							me.Display["C" ~ (i + 1)] = "----";
							me.Display.CFont[i] = FONT.large;
						}
					} else {
						me.Display["C" ~ (i + 1)] = "----";
						me.Display.CFont[i] = FONT.large;
					}
					
					if (me.Value.list[i].wp.speed_cstr_type == nil) {
						me.Display["R" ~ (i + 1) ~ "B"] = "---/";
						me.Display.RBFont[i] = FONT.large;
					} else if (i > 1 and me.Value.wpIndex > 0 and me.Value.list[i - 1].wp.speed_cstr_type != nil and
					me.Value.list[i].wp.speed_cstr == me.Value.list[i - 1].wp.speed_cstr and me.Value.list[i].wp.speed_cstr_type == me.Value.list[i - 1].wp.speed_cstr_type) {
						me.Display["R" ~ (i + 1) ~ "B"] = "\" /";
						me.Display.RBFont[i] = FONT.large;
					} else {
						me.Display["R" ~ (i + 1) ~ "B"] = sprintf("%d", me.Value.list[i].wp.speed_cstr) ~ "/";
						if (me.Value.list[i].wp.speed_cstr_type == "computed" or me.Value.list[i].wp.speed_cstr_type == "computed-mach") {
							me.Display.RBFont[i] = FONT.small;
						} else {
							me.Display.RBFont[i] = FONT.large;
						}
					}
					
					if (me.Value.list[i].wp.alt_cstr_type == nil) {
						me.Display["R" ~ (i + 1)] = "-----";
						me.Display.RFont[i] = FONT.large;
					} else if (i > 1 and me.Value.wpIndex > 0 and me.Value.list[i - 1].wp.alt_cstr_type != nil and
					me.Value.list[i].wp.alt_cstr == me.Value.list[i - 1].wp.alt_cstr and me.Value.list[i].wp.alt_cstr_type == me.Value.list[i - 1].wp.alt_cstr_type) {
						me.Display["R" ~ (i + 1)] = "\"  ";
						me.Display.RFont[i] = FONT.large;
					} else {
						if (me.Value.list[i].wp.alt_cstr_type == "above") {
							me.Value.altPrefix = "+";
						} else if (me.Value.list[i].wp.alt_cstr_type == "below") {
							me.Value.altPrefix = "-";
						} else {
							me.Value.altPrefix = "";
						}
						
						# Temporary, until sufficient logic exists to determine which waypoints are climb and descent
						if (fms.Internal.phase < 3 and me.Value.list[i].wp.alt_cstr >= fms.flightData.climbTransAlt) { # Climb FL
							me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ "FL" ~ sprintf("%03d", math.round(me.Value.list[i].wp.alt_cstr / 100));
						} else if (fms.Internal.phase >= 3 and me.Value.list[i].wp.alt_cstr >= fms.flightData.descentTransAlt) { # Descent FL
							me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ "FL" ~ sprintf("%03d", math.round(me.Value.list[i].wp.alt_cstr / 100));
						} else { # Altitude
							me.Display["R" ~ (i + 1)] = me.Value.altPrefix ~ sprintf("%d", me.Value.list[i].wp.alt_cstr);
						}
						
						if (me.Value.list[i].wp.alt_cstr_type == "computed") {
							me.Display.RFont[i] = FONT.small;
						} else {
							me.Display.RFont[i] = FONT.large;
						}
					}
				}
			} else {
				me.Display["L" ~ (i + 1)] = "";
				me.Display["C" ~ (i + 1)] = "";
				me.Display["R" ~ (i + 1)] = "";
				me.Display["R" ~ (i + 1) ~ "B"] = "";
			}
		}
	},
	stageArbitrary: func() {
		me.scratchpadSize = size(me.scratchpad);
		
		if (me.scratchpadSize == 5) { # Fix
			me.Value.result = fms.FPController.getWpGhostByID(me.Value.temporarySourceId, "fix", me.scratchpad, me.id);
		} else if (me.scratchpadSize >= 1 and me.scratchpadSize <= 3) { # Navaid
			me.Value.result = fms.FPController.getWpGhostByID(me.Value.temporarySourceId, "navaid", me.scratchpad, me.id);
		} else if (me.scratchpadSize == 4) { # Airport
			me.Value.result = fms.FPController.getWpGhostByID(me.Value.temporarySourceId, "airport", me.scratchpad, me.id);
		} else {
			unit[me.id].setMessage("FORMAT ERROR");
			return;
		}
		
		if (me.Value.result == 2) {
			unit[me.id].scratchpadClear();
			unit[me.id].setPage("duplicateWp");
		} else if (me.Value.result == 1) {
			unit[me.id].setMessage("NOT IN DATA BASE");
		} else {
			if (!fms.FPController.temporaryActive[me.id]) fms.FPController.createTemporary(me.id, 0, 1);
			fms.FPController.dirIntcArbitraryGhost(me.Value.temporarySourceId, me.Value.result); # Result is a waypoint ghost here
			me.Value.selectedId = me.Value.result.id;
			unit[me.id].scratchpadClear();
		}
	},
	stageFromFP: func(i) { # i > 0
		if (me.Value.list[i] != nil and me.scratchpadState == 1) {
			if (me.Value.list[i].type == "wp") {
				me.Value.gotPlan = me.Value.list[i].plan;
				
				if (me.Value.list[i].wp.id != "DISCONTINUITY") {
					if (!fms.FPController.temporaryActive[me.id]) fms.FPController.createTemporary(me.id, 0, 1);
						
					if (me.Value.gotPlan == me.Value.sourceId and me.Value.list[i].wp.index > 0) { # Must not be FROM and from the active plan to do this type of dirIntc
						fms.FPController.dirIntcInSequenceWP(me.Value.temporarySourceId, me.Value.list[i].wp.index);
					} else {
						if (me.Value.gotPlan == 1) { # If it's in the alternate
							fms.FPController.dirIntcFPWP(me.Value.temporarySourceId, 1, me.Value.list[i].wp.index);
						} else {
							fms.FPController.dirIntcFPWP(me.Value.temporarySourceId, me.Value.temporarySourceId, me.Value.list[i].wp.index);
						}
					}
					
					me.Value.selectedId = me.Value.list[i].wp.id;
					me.Value.indexStart = 0;
				} else {
					unit[me.id].setMessage("NOT ALLOWED");
				}
			} else {
				unit[me.id].setMessage("NOT ALLOWED");
			}
		} else {
			unit[me.id].setMessage("NOT ALLOWED");
		}
	},
	arrowKey: func(d) { # With wraparound
		if (me.Value.size > 6) {
			me.Value.indexStartCalc = me.Value.indexStart + d;
			
			if (me.Value.indexStartCalc > me.Value.size - 1) me.Value.indexStart = 0;
			else if (me.Value.indexStartCalc < 0) me.Value.indexStart = me.Value.size - 1;
			else me.Value.indexStart = me.Value.indexStartCalc;
		} else {
			me.Value.indexStart = 0;
			unit[me.id].setMessage("NOT ALLOWED");
		}
	},
	softKey: func(k) {
		me.scratchpad = unit[me.id].scratchpad;
		me.scratchpadState = unit[me.id].scratchpadState();
		
		if (k == "l1") {
			if (me.Value.selectedId != "" and me.scratchpadState == 1) {
				fms.FPController.executeTemporary(0, me.id);
				unit[me.id].setPage("fpln");
			} else if (me.scratchpadState == 2) {
				me.stageArbitrary();
			} else {
				unit[me.id].setMessage("NOT ALLOWED");
			}
		} else if (k == "l2") {
			if (me.Value.selectedId != "") { # ABEAM POINTS
				unit[me.id].setMessage("NOT ALLOWED");
			} else {
				me.stageFromFP(1);
			}
		} else if (k == "l3") {
			me.stageFromFP(2);
		} else if (k == "l4") {
			me.stageFromFP(3);
		} else if (k == "l5") {
			me.stageFromFP(4);
		} else if (k == "l6") {
			me.stageFromFP(5);
		} else {
			unit[me.id].setMessage("NOT ALLOWED");
		}
	},
};
