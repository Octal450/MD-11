# McDonnell Douglas MD-11 Property Tree Setup
# Copyright (c) 2027 Josh Davidson (Octal450)
# Nodes organized like property tree, except when lots of identical (example: Gear wow), where vectors are used to make it easier
# Anything that says Temp is set by another file to avoid multiple getValue calls
# Usage Example: pts.Class.SubClass.node.getValue()

var Consumables = {
	Fuel: {
		Tank: {
			capacityGalUs: [props.globals.getNode("/consumables/fuel/tank[0]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[1]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[2]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[3]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[4]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[5]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[6]/capacity-gal_us"), props.globals.getNode("/consumables/fuel/tank[7]/capacity-gal_us")],
			densityPpg: [props.globals.getNode("/consumables/fuel/tank[0]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[1]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[2]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[3]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[4]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[5]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[6]/density-ppg"), props.globals.getNode("/consumables/fuel/tank[7]/density-ppg")],
			levelLbs: [props.globals.getNode("/consumables/fuel/tank[0]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[1]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[2]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[3]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[4]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[5]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[6]/level-lbs"), props.globals.getNode("/consumables/fuel/tank[7]/level-lbs")],
		},
		totalFuelActual: props.globals.getNode("/consumables/fuel/total-fuel-actual"),
	},
};

var Controls = {
	Cockpit: {
		apDisc: [props.globals.getNode("/controls/cockpit/ap-disc-1"), props.globals.getNode("/controls/cockpit/ap-disc-2")],
		shadeLeftCmd: props.globals.getNode("/controls/cockpit/shade-left-cmd"),
		shadeRightCmd: props.globals.getNode("/controls/cockpit/shade-right-cmd"),
	},
	Flight: {
		aileronTrim: props.globals.getNode("/controls/flight/aileron-trim"),
		autoCoordination: props.globals.getNode("/controls/flight/auto-coordination", 1),
		autoSlatTimer: props.globals.getNode("/controls/flight/auto-slat-timer"),
		dialAFlap: props.globals.getNode("/controls/flight/dial-a-flap"),
		elevatorTrim: props.globals.getNode("/controls/flight/elevator-trim"),
		flaps: props.globals.getNode("/controls/flight/flaps"),
		flapsTemp: 0,
		rudderTrim: props.globals.getNode("/controls/flight/rudder-trim"),
		speedbrake: props.globals.getNode("/controls/flight/speedbrake"),
		speedbrakeArm: props.globals.getNode("/controls/flight/speedbrake-arm"),
		speedbrakeTemp: 0,
	},
	Lighting: {
		beacon: props.globals.getNode("/controls/lighting/beacon"),
		emerLt: props.globals.getNode("/controls/lighting/emer-lt"),
		landingLightL: props.globals.getNode("/controls/lighting/landing-light-l"),
		landingLightN: props.globals.getNode("/controls/lighting/landing-light-n"),
		landingLightR: props.globals.getNode("/controls/lighting/landing-light-r"),
		logoLights: props.globals.getNode("/controls/lighting/logo-lights"),
		navLights: props.globals.getNode("/controls/lighting/nav-lights"),
		strobeLights: props.globals.getNode("/controls/lighting/strobe-lights"),
		thunderstorm: props.globals.getNode("/controls/lighting/thunderstorm"),
		turnoffLightL: props.globals.getNode("/controls/lighting/turnoff-light-l"),
		turnoffLightR: props.globals.getNode("/controls/lighting/turnoff-light-r"),
	},
	Switches: {
		adgHandle: props.globals.getNode("/controls/switches/adg-handle"),
		annunDim: props.globals.getNode("/controls/switches/annun-dim"),
		annunTest: props.globals.getNode("/controls/switches/annun-test"),
		gpws: props.globals.getNode("/controls/switches/gpws"),
		gpwsCover: props.globals.getNode("/controls/switches/gpws-cover"),
		minimumsBaro: props.globals.getNode("/controls/switches/minimums-baro"),
		minimumsMode: props.globals.getNode("/controls/switches/minimums-mode"),
		minimumsRa: props.globals.getNode("/controls/switches/minimums-ra"),
		noSmokingSign: props.globals.getNode("/controls/switches/no-smoking-sign"),
		seatbeltSign: props.globals.getNode("/controls/switches/seatbelt-sign"),
		wiperL: props.globals.getNode("/controls/switches/wiper-l"),
		wiperR: props.globals.getNode("/controls/switches/wiper-r"),
	},
};

var Environment = {
	temperatureDegC: props.globals.getNode("/environment/temperature-degc"),
};

var Fdm = {
	JSBSim: {
		Aero: {
			alphaDegDamped: props.globals.getNode("/fdm/jsbsim/aero/alpha-deg-damped"),
		},
		Contact: {
			anyWowOut: props.globals.getNode("/fdm/jsbsim/contact/any-wow-out"),
		},
		Inertia: {
			cgPercentMac: props.globals.getNode("/fdm/jsbsim/inertia/cg-percent-mac"),
			weightLbs: props.globals.getNode("/fdm/jsbsim/inertia/weight-lbs"),
			zfwLbs: props.globals.getNode("/fdm/jsbsim/inertia/zfw-lbs"),
			zfwcgPercentMac: props.globals.getNode("/fdm/jsbsim/inertia/zfwcg-percent-mac"),
		},
		Propulsion: {
			Engine: {
				n1: [props.globals.getNode("/fdm/jsbsim/propulsion/engine[0]/n1"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[1]/n1"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[2]/n1"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[3]/n1")],
				n2: [props.globals.getNode("/fdm/jsbsim/propulsion/engine[0]/n2"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[1]/n2"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[2]/n2"), props.globals.getNode("/fdm/jsbsim/propulsion/engine[3]/n2")],
			},
			setRunning: props.globals.getNode("/fdm/jsbsim/propulsion/set-running"),
			tatC: props.globals.getNode("/fdm/jsbsim/propulsion/tat-c"),
			Tank: {
				contentLbs: [props.globals.getNode("/fdm/jsbsim/propulsion/tank[0]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[1]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[2]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[3]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[4]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[5]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[6]/contents-lbs"), props.globals.getNode("/fdm/jsbsim/propulsion/tank[7]/contents-lbs")],
			},
		},
	},
};

var Gear = {
	rollspeedMs: [props.globals.getNode("/gear/gear[0]/rollspeed-ms"), props.globals.getNode("/gear/gear[1]/rollspeed-ms"), props.globals.getNode("/gear/gear[2]/rollspeed-ms"), props.globals.getNode("/gear/gear[3]/rollspeed-ms")],
	wow: [props.globals.getNode("/gear/gear[0]/wow"), props.globals.getNode("/gear/gear[1]/wow"), props.globals.getNode("/gear/gear[2]/wow"), props.globals.getNode("/gear/gear[3]/wow")],
};

var Instrumentation = {
	Acp: {
		adf1On: [props.globals.getNode("/instrumentation/acp[0]/adf1-on")],
		adf2On: [props.globals.getNode("/instrumentation/acp[0]/adf2-on")],
		cabOn: [props.globals.getNode("/instrumentation/acp[0]/cab-on")],
		ident: [props.globals.getNode("/instrumentation/acp[0]/ident"), props.globals.getNode("/instrumentation/acp[1]/ident"), props.globals.getNode("/instrumentation/acp[2]/ident")],
		ils1On: [props.globals.getNode("/instrumentation/acp[0]/ils1-on")],
		ils2On: [props.globals.getNode("/instrumentation/acp[0]/ils2-on")],
		intOn: [props.globals.getNode("/instrumentation/acp[0]/int-on")],
		mic: [props.globals.getNode("/instrumentation/acp[0]/mic")],
		mkrOn: [props.globals.getNode("/instrumentation/acp[0]/mkr-on")],
		paOn: [props.globals.getNode("/instrumentation/acp[0]/pa-on")],
		vhf1On: [props.globals.getNode("/instrumentation/acp[0]/vhf1-on")],
		vhf2On: [props.globals.getNode("/instrumentation/acp[0]/vhf2-on")],
		vhf3On: [props.globals.getNode("/instrumentation/acp[0]/vhf3-on")],
		vor1On: [props.globals.getNode("/instrumentation/acp[0]/vor1-on")],
		vor2On: [props.globals.getNode("/instrumentation/acp[0]/vor2-on")],
	},
	Adf: {
		Frequencies: {
			selectedKhz: [props.globals.getNode("/instrumentation/adf[0]/frequencies/selected-khz"), props.globals.getNode("/instrumentation/adf[1]/frequencies/selected-khz")],
		},
	},
	AirspeedIndicator: {
		indicatedMach: props.globals.getNode("/instrumentation/airspeed-indicator/indicated-mach"),
		indicatedSpeedKt: props.globals.getNode("/instrumentation/airspeed-indicator/indicated-speed-kt"),
	},
	Altimeter: {
		indicatedAltitudeFt: props.globals.getNode("/instrumentation/altimeter/indicated-altitude-ft"),
		inhg: props.globals.getNode("/instrumentation/altimeter/inhg"),
		oldQnh: props.globals.getNode("/instrumentation/altimeter/oldqnh"),
		qfe: props.globals.getNode("/instrumentation/altimeter/qfe"),
		settingHpa: props.globals.getNode("/instrumentation/altimeter/setting-hpa"),
		settingInhg: props.globals.getNode("/instrumentation/altimeter/setting-inhg"),
		std: props.globals.getNode("/instrumentation/altimeter/std"),
	},
	Comm: {
		Frequencies: {
			selectedMhz: [props.globals.getNode("/instrumentation/comm[0]/frequencies/selected-mhz"), props.globals.getNode("/instrumentation/comm[1]/frequencies/selected-mhz"), props.globals.getNode("/instrumentation/comm[2]/frequencies/selected-mhz")],
			selectedMhzFmt: [props.globals.getNode("/instrumentation/comm[0]/frequencies/selected-mhz-fmt"), props.globals.getNode("/instrumentation/comm[1]/frequencies/selected-mhz-fmt"), props.globals.getNode("/instrumentation/comm[2]/frequencies/selected-mhz-fmt")],
			standbyMhz: [props.globals.getNode("/instrumentation/comm[0]/frequencies/standby-mhz"), props.globals.getNode("/instrumentation/comm[1]/frequencies/standby-mhz"), props.globals.getNode("/instrumentation/comm[2]/frequencies/standby-mhz")],
			standbyMhzFmt: [props.globals.getNode("/instrumentation/comm[0]/frequencies/standby-mhz-fmt"), props.globals.getNode("/instrumentation/comm[1]/frequencies/standby-mhz-fmt"), props.globals.getNode("/instrumentation/comm[2]/frequencies/standby-mhz-fmt")],
		},
	},
	Dme: {
		indicatedDistanceNm: [props.globals.getNode("/instrumentation/dme[0]/indicated-distance-nm"), props.globals.getNode("/instrumentation/dme[1]/indicated-distance-nm"), props.globals.getNode("/instrumentation/dme[2]/indicated-distance-nm")],
		inRange: [props.globals.getNode("/instrumentation/dme[0]/in-range"), props.globals.getNode("/instrumentation/dme[1]/in-range"), props.globals.getNode("/instrumentation/dme[2]/in-range")],
	},
	Du: {
		duDimmer: [props.globals.getNode("/instrumentation/du/du1-dimmer"), props.globals.getNode("/instrumentation/du/du2-dimmer"), props.globals.getNode("/instrumentation/du/du3-dimmer"), props.globals.getNode("/instrumentation/du/du4-dimmer"), props.globals.getNode("/instrumentation/du/du5-dimmer"), props.globals.getNode("/instrumentation/du/du6-dimmer")],
		irsCapt: props.globals.getNode("/instrumentation/du/irs-capt"),
		irsFo: props.globals.getNode("/instrumentation/du/irs-fo"),
		},
	Ead: {
		checklist: props.globals.getNode("/instrumentation/ead/checklist"),
		checklistRed: props.globals.getNode("/instrumentation/ead/checklist-red"),
		egtMax: [props.globals.getNode("/instrumentation/ead/egt-max[0]"), props.globals.getNode("/instrumentation/ead/egt-max[1]"), props.globals.getNode("/instrumentation/ead/egt-max[2]")],
		egtYellowTimer: [props.globals.getNode("/instrumentation/ead/egt-yellow-timer[0]"), props.globals.getNode("/instrumentation/ead/egt-yellow-timer[1]"), props.globals.getNode("/instrumentation/ead/egt-yellow-timer[2]")],
	},
	Efis: {
		hdgTrkSelected: [props.globals.initNode("/instrumentation/efis[0]/hdg-trk-selected", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/hdg-trk-selected", 0, "BOOL")],
		Inputs: {
			arpt: [props.globals.initNode("/instrumentation/efis[0]/inputs/arpt", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/arpt", 0, "BOOL")],
			data: [props.globals.initNode("/instrumentation/efis[0]/inputs/data", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/data", 0, "BOOL")],
			lhVorAdf: [props.globals.initNode("/instrumentation/efis[0]/inputs/lh-vor-adf", 0, "INT"), props.globals.initNode("/instrumentation/efis[1]/inputs/lh-vor-adf", 0, "INT")],
			ndCentered: [props.globals.initNode("/instrumentation/efis[0]/inputs/nd-centered", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/nd-centered", 0, "BOOL")],
			planWptIndex: [props.globals.initNode("/instrumentation/efis[0]/inputs/plan-wpt-index", -1, "INT"), props.globals.initNode("/instrumentation/efis[1]/inputs/plan-wpt-index", -1, "INT")],
			rangeNm: [props.globals.initNode("/instrumentation/efis[0]/inputs/range-nm", 10, "INT"), props.globals.initNode("/instrumentation/efis[1]/inputs/range-nm", 10, "INT")],
			rhVorAdf: [props.globals.initNode("/instrumentation/efis[0]/inputs/rh-vor-adf", 0, "INT"), props.globals.initNode("/instrumentation/efis[1]/inputs/rh-vor-adf", 0, "INT")],
			sta: [props.globals.initNode("/instrumentation/efis[0]/inputs/sta", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/sta", 0, "BOOL")],
			tfc: [props.globals.initNode("/instrumentation/efis[0]/inputs/tfc", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/tfc", 0, "BOOL")],
			wpt: [props.globals.initNode("/instrumentation/efis[0]/inputs/wpt", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/inputs/wpt", 0, "BOOL")],
		},
		Mfd: {
			displayMode: [props.globals.initNode("/instrumentation/efis[0]/mfd/display-mode", "MAP", "STRING"), props.globals.initNode("/instrumentation/efis[1]/mfd/display-mode", "MAP", "STRING")],
			trueNorth: [props.globals.initNode("/instrumentation/efis[0]/mfd/true-north", 0, "BOOL"), props.globals.initNode("/instrumentation/efis[1]/mfd/true-north", 0, "BOOL")],
		},
	},
	Isfd: {
		slipSkid: props.globals.initNode("/instrumentation/isfd/slip-skid", 0, "DOUBLE"),
	},
	MarkerBeacon: {
		inner: props.globals.getNode("/instrumentation/marker-beacon/inner"),
		middle: props.globals.getNode("/instrumentation/marker-beacon/middle"),
		outer: props.globals.getNode("/instrumentation/marker-beacon/outer"),
	},
	Mcdu: {
		dimmer: [props.globals.getNode("/instrumentation/mcdu[0]/dimmer"), props.globals.getNode("/instrumentation/mcdu[1]/dimmer"), props.globals.getNode("/instrumentation/mcdu[2]/dimmer")],
	},
	MkViii: {
		Inputs: {
			Discretes: {
				momentaryFlapOverride: props.globals.getNode("/instrumentation/mk-viii/inputs/discretes/momentary-flap-override"),
				selfTest: props.globals.getNode("/instrumentation/mk-viii/inputs/discretes/self-test"),
			},
		},
		Outputs: {
			Arinc429: {
				egpwsAlertDiscrete1: props.globals.getNode("/instrumentation/mk-viii/outputs/arinc429/egpws-alert-discrete-1"),
			},
		},
	},
	Nav: {
		Frequencies: {
			selectedMhz: [props.globals.getNode("/instrumentation/nav[0]/frequencies/selected-mhz"), props.globals.getNode("/instrumentation/nav[1]/frequencies/selected-mhz"), props.globals.getNode("/instrumentation/nav[2]/frequencies/selected-mhz")],
		},
		headingNeedleDeflectionNorm: [props.globals.getNode("/instrumentation/nav[0]/heading-needle-deflection-norm"), props.globals.getNode("/instrumentation/nav[1]/heading-needle-deflection-norm"), props.globals.getNode("/instrumentation/nav[2]/heading-needle-deflection-norm")],
		gsInRange: [props.globals.getNode("/instrumentation/nav[0]/gs-in-range"), props.globals.getNode("/instrumentation/nav[1]/gs-in-range"), props.globals.getNode("/instrumentation/nav[2]/gs-in-range")],
		gsNeedleDeflectionNorm: [props.globals.getNode("/instrumentation/nav[0]/gs-needle-deflection-norm"), props.globals.getNode("/instrumentation/nav[1]/gs-needle-deflection-norm"), props.globals.getNode("/instrumentation/nav[2]/gs-needle-deflection-norm")],
		hasGs: [props.globals.getNode("/instrumentation/nav[0]/has-gs"), props.globals.getNode("/instrumentation/nav[1]/has-gs"), props.globals.getNode("/instrumentation/nav[2]/has-gs")],
		inRange: [props.globals.getNode("/instrumentation/nav[0]/in-range"), props.globals.getNode("/instrumentation/nav[1]/in-range"), props.globals.getNode("/instrumentation/nav[2]/in-range")],
		navId: [props.globals.getNode("/instrumentation/nav[0]/nav-id"), props.globals.getNode("/instrumentation/nav[1]/nav-id"), props.globals.getNode("/instrumentation/nav[2]/nav-id")],
		navLoc: [props.globals.getNode("/instrumentation/nav[0]/nav-loc"), props.globals.getNode("/instrumentation/nav[1]/nav-loc"), props.globals.getNode("/instrumentation/nav[2]/nav-loc")],
		Radials: {
			selectedDeg: [props.globals.getNode("/instrumentation/nav[0]/radials/selected-deg"), props.globals.getNode("/instrumentation/nav[1]/radials/selected-deg"), props.globals.getNode("/instrumentation/nav[2]/radials/selected-deg")],
		},
		signalQualityNorm: [props.globals.getNode("/instrumentation/nav[0]/signal-quality-norm"), props.globals.getNode("/instrumentation/nav[1]/signal-quality-norm"), props.globals.getNode("/instrumentation/nav[2]/signal-quality-norm")],
	},
	Pfd: {
		hdgPreSel: props.globals.initNode("/instrumentation/pfd/heading-pre-sel", 0, "DOUBLE"),
		hdgSel: props.globals.initNode("/instrumentation/pfd/heading-sel", 0, "DOUBLE"),
		hdgDeg: [props.globals.initNode("/instrumentation/pfd/heading-deg[0]", 0, "DOUBLE"), props.globals.initNode("/instrumentation/pfd/heading-deg[1]", 0, "DOUBLE")],
		ktsMachFms: props.globals.getNode("/instrumentation/pfd/kts-mach-fms"),
		ktsMachFmsEcon: props.globals.getNode("/instrumentation/pfd/kts-mach-fms-econ"),
		ktsMachPreSel: props.globals.getNode("/instrumentation/pfd/kts-mach-pre-sel"),
		ktsMachSel: props.globals.getNode("/instrumentation/pfd/kts-mach-sel"),
		slipSkid: props.globals.getNode("/instrumentation/pfd/slip-skid"),
		spdFms: props.globals.getNode("/instrumentation/pfd/spd-fms"),
		spdFmsEcon: props.globals.getNode("/instrumentation/pfd/spd-fms-econ"),
		spdPreSel: props.globals.getNode("/instrumentation/pfd/spd-pre-sel"),
		spdSel: props.globals.getNode("/instrumentation/pfd/spd-sel"),
		speedTrend: props.globals.initNode("/instrumentation/pfd/speed-trend", 0, "DOUBLE"),
		trackBug: [props.globals.initNode("/instrumentation/pfd/track-bug[0]", 0, "DOUBLE"), props.globals.initNode("/instrumentation/pfd/track-bug[1]", 0, "DOUBLE")],
		vsBugDn: props.globals.getNode("/instrumentation/pfd/vs-bug-dn"),
		vsBugUp: props.globals.getNode("/instrumentation/pfd/vs-bug-up"),
		vsNeedleDn: props.globals.getNode("/instrumentation/pfd/vs-needle-dn"),
		vsNeedleUp: props.globals.getNode("/instrumentation/pfd/vs-needle-up"),
		vsDigit: props.globals.getNode("/instrumentation/pfd/vs-digit"),
	},
	Sd: {
		Config: {
			aileronL: props.globals.getNode("/instrumentation/sd/config/aileron-l"),
			aileronR: props.globals.getNode("/instrumentation/sd/config/aileron-r"),
			elevatorL: props.globals.getNode("/instrumentation/sd/config/elevator-l"),
			elevatorR: props.globals.getNode("/instrumentation/sd/config/elevator-r"),
		},
		Eng: {
			oilQtyCline: [props.globals.getNode("/instrumentation/sd/eng/oil-qty-cline[0]"), props.globals.getNode("/instrumentation/sd/eng/oil-qty-cline[1]"), props.globals.getNode("/instrumentation/sd/eng/oil-qty-cline[2]")],
		},
		Fuel: {
			fu: [props.globals.getNode("/instrumentation/sd/fuel/fu[0]"), props.globals.getNode("/instrumentation/sd/fuel/fu[1]"), props.globals.getNode("/instrumentation/sd/fuel/fu[2]")],
			fuResetTrim: [props.globals.getNode("/instrumentation/sd/fuel/fu-reset-trim[0]"), props.globals.getNode("/instrumentation/sd/fuel/fu-reset-trim[1]"), props.globals.getNode("/instrumentation/sd/fuel/fu-reset-trim[2]")],
		},
	},
};

var Limits = {
	MassAndBalance: {
		maximumLandingMassLbs: props.globals.getNode("/limits/mass-and-balance/maximum-landing-mass-lbs"),
		maximumTakeoffMassLbs: props.globals.getNode("/limits/mass-and-balance/maximum-takeoff-mass-lbs"),
	},
};

var Options = {
	eng: props.globals.getNode("/options/eng"),
	freighter: props.globals.getNode("/options/freighter"),
	type: props.globals.getNode("/options/type"),
};

var Orientation = {
	headingDeg: props.globals.getNode("/orientation/heading-deg"),
	headingMagneticDeg: props.globals.getNode("/orientation/heading-magnetic-deg"),
	pitchDeg: props.globals.getNode("/orientation/pitch-deg"),
	rollDeg: props.globals.getNode("/orientation/roll-deg"),
	trackDeg: props.globals.getNode("/orientation/track-deg"),
};

var Payload = {
	Armament: {
		msg: props.globals.getNode("/payload/armament/msg"),
	},
	Weight: {
		maxLb: [props.globals.getNode("/payload/weight[0]/max-lb"), props.globals.getNode("/payload/weight[1]/max-lb"), props.globals.getNode("/payload/weight[2]/max-lb"), props.globals.getNode("/payload/weight[3]/max-lb"), props.globals.getNode("/payload/weight[4]/max-lb"), props.globals.getNode("/payload/weight[5]/max-lb")],
		weightLb: [props.globals.getNode("/payload/weight[0]/weight-lb"), props.globals.getNode("/payload/weight[1]/weight-lb"), props.globals.getNode("/payload/weight[2]/weight-lb"), props.globals.getNode("/payload/weight[3]/weight-lb"), props.globals.getNode("/payload/weight[4]/weight-lb"), props.globals.getNode("/payload/weight[5]/weight-lb")],
	},
};

var Position = {
	gearAglFt: props.globals.getNode("/position/gear-agl-ft"),
	node: props.globals.getNode("/position"),
	wow: props.globals.getNode("/position/wow"),
	wowTemp: 0,
};

var Services = {
	Chocks: {
		enable: props.globals.getNode("/services/chocks/enable"),
		enableTemp: 1,
	},
};

var Sim = {
	CurrentView: {
		fieldOfView: props.globals.getNode("/sim/current-view/field-of-view", 1),
		headingOffsetDeg: props.globals.getNode("/sim/current-view/heading-offset-deg", 1),
		name: props.globals.getNode("/sim/current-view/name", 1),
		pitchOffsetDeg: props.globals.getNode("/sim/current-view/pitch-offset-deg", 1),
		rollOffsetDeg: props.globals.getNode("/sim/current-view/roll-offset-deg", 1),
		viewNumber: props.globals.getNode("/sim/current-view/view-number", 1),
		viewNumberRaw: props.globals.getNode("/sim/current-view/view-number-raw", 1),
		xOffsetM: props.globals.getNode("/sim/current-view/x-offset-m", 1),
		yOffsetM: props.globals.getNode("/sim/current-view/y-offset-m", 1),
		zOffsetDefault: props.globals.getNode("/sim/current-view/z-offset-default", 1),
		zOffsetM: props.globals.getNode("/sim/current-view/z-offset-m", 1),
		zOffsetMaxM: props.globals.getNode("/sim/current-view/z-offset-max-m", 1),
		zOffsetMinM: props.globals.getNode("/sim/current-view/z-offset-min-m", 1),
	},
	Model: {
		wingflexEnable: props.globals.getNode("/sim/model/wingflex-enable"),
	},
	Rendering: {
		Headshake: {
			enabled: props.globals.getNode("/sim/rendering/headshake/enabled"),
		},
	},
	Replay: {
		replayState: props.globals.getNode("/sim/replay/replay-state"),
	},
	Sound: {
		btn1: props.globals.initNode("/sim/sound/btn1", 0, "BOOL"),
		btn2: props.globals.initNode("/sim/sound/btn2", 0, "BOOL"),
		btn3: props.globals.initNode("/sim/sound/btn3", 0, "BOOL"),
		flapsClick: props.globals.initNode("/sim/sound/flaps-click", 0, "BOOL"),
		knb1: props.globals.initNode("/sim/sound/knb1", 0, "BOOL"),
		noSmokingSign: props.globals.initNode("/sim/sound/no-smoking-sign", 0, "BOOL"),
		noSmokingSignInhibit: props.globals.initNode("/sim/sound/no-smoking-sign-inhibit", 0, "BOOL"),
		seatbeltSign: props.globals.initNode("/sim/sound/seatbelt-sign", 0, "BOOL"),
		speedbrakeClick: props.globals.initNode("/sim/sound/speedbrake-click", 0, "BOOL"),
		speedbrakeArmClick: props.globals.initNode("/sim/sound/speedbrake-arm-click", 0, "BOOL"),
		switch1: props.globals.initNode("/sim/sound/switch1", 0, "BOOL"),
	},
	Time: {
		deltaRealtimeSec: props.globals.getNode("/sim/time/delta-realtime-sec"),
		elapsedSec: props.globals.getNode("/sim/time/elapsed-sec"),
	},
	View: {
		Config: {
			defaultFieldOfViewDeg: props.globals.getNode("/sim/view/config/default-field-of-view-deg", 1),
		},
	},
};

var Systems = {
	Acconfig: {
		Options: {
			cabinTempF: props.globals.getNode("/systems/acconfig/options/cabin-temp-f"),
			deflectedAileron: props.globals.getNode("/systems/acconfig/options/deflected-aileron"),
			engTapes: props.globals.getNode("/systems/acconfig/options/eng-tapes"),
			isfd: props.globals.getNode("/systems/acconfig/options/isfd"),
			n1BelowEpr: props.globals.getNode("/systems/acconfig/options/n1-below-epr"),
			risingRunwayTBar: props.globals.getNode("/systems/acconfig/options/rising-runway-t-bar"),
			singleCueFd: props.globals.getNode("/systems/acconfig/options/single-cue-fd"),
		}
	},
	Caws: {
		ApOff: {
			hornSilenceEnabled: props.globals.getNode("/systems/caws/apoff/horn-silence-enabled"),
		},
	},
	Core: {
		blinkFast: props.globals.getNode("/systems/core/blink-fast"),
		blinkMed: props.globals.getNode("/systems/core/blink-med"),
		blinkMed2: props.globals.getNode("/systems/core/blink-med-2"),
	},
	Misc: {
		minimums: props.globals.getNode("/systems/misc/minimums"),
		minimumsMode: props.globals.getNode("/systems/misc/minimums-mode"),
		minimumsRefAlt: props.globals.getNode("/systems/misc/minimums-ref-alt"),
	},
	Shake: {
		shaking: props.globals.getNode("/systems/shake/shaking"),
	},
};

var Velocities = {
	airspeedKt: props.globals.getNode("/velocities/airspeed-kt"),
	groundspeedKt: props.globals.getNode("/velocities/groundspeed-kt"),
	groundspeedKtTemp: 0,
};
