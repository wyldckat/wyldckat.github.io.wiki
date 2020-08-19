= The old list of things I wanted to have done =
This was moved out from the [Home](Home) wiki page... the majority has been changed to past-tense, but I might have forgotten about something or other in it.

==== vtkPOFFReader ====

Need to look into what was done for ParaView 5.3.0, to see if any of the below still matter.

# [https://github.com/7islands/vtkPOFFReader/pull/9]
#* Need to review the code and split the test cases from the source code.
# [http://www.cfd-online.com/Forums/openfoam-paraview/61047-native-paraview-reader-bugs-14.html#post552781]
# [http://sourceforge.net/p/openfoam-extend/ticketsfoamextendrelease/290/]


==== Threads and posts I wanted to answer to: ====

'''Notes''':
* Please feel free to check these links and to answer to them yourself!

Pending:
# Objective for... uhm... sometime in 2016 - Finish wrapping up the pending topics here: [http://www.cfd-online.com/Forums/openfoam-installation/102534-discussion-restructuring-installation-page-openfoamwiki-net.html]
#* [http://openfoamwiki.net/index.php/User:Wyldckat#List_of_pages_I_have_yet_to_finish_writing]
#** [http://openfoamwiki.net/index.php/Installation/Linux/OpenFOAM-2.1.1#Building_Code_Documentation]
#** TODO: [http://openfoamwiki.net/index.php?title=Installation/Build_the_Code_Documentation_with_Doxygen&action=edit]
<pre>
TODO...

[[Category:Installing OpenFOAM - Other Details]]
</pre>
# Notes for ParaView:
#* http://www.cfd-online.com/Forums/openfoam-installation/136504-paraview-not-found-when-installing-openfoam-ubuntu-14-04-a.html#post495256
# Getting started on the wiki:
#* https://openfoamwiki.net/index.php/Help:Editing
#* https://openfoamwiki.net/index.php/Main_Policy


Bugs to be fixed on repositories I have:
* [https://github.com/wyldckat/solidMechanics/issues/1]
* [https://github.com/wyldckat/FluidStructureInteraction/issues/1]
* [https://github.com/wyldckat/evapVOFHardt/]
** [https://www.cfd-online.com/Forums/openfoam-programming-development/135891-problem-compiling-new-solver.html#post642585]


===== TO-DO - Installation related threads =====

* Need to revise the instructions at the wiki and make it perfectly clear that the instructions on the wiki are unofficial...
* Need to write instructions on how to release disk space, by deleting unwanted intermediate files.
* [https://www.cfd-online.com/Forums/openfoam-installation/182250-something-wrong-allwmake.html#post632467]
** Need to revise root exiting instructions, so that they are perfectly clear that "you should exit!".
* [http://www.cfd-online.com/Forums/openfoam-installation/177207-swak4foam-installation-error-2-2-0-ubuntu-12-04-lts.html]
* [http://www.cfd-online.com/Forums/openfoam-post-processing/68061-foamtotecplot360-6.html#post619277]
* [http://www.cfd-online.com/Forums/openfoam-installation/72543-openfoam-1-6-x-64-bit-machine.html#post615433]
* [https://openfoamwiki.net/index.php/Installation/Linux/OpenFOAM-4.0/CentOS_SL_RHEL] - missing 7.x
** Details at [http://www.cfd-online.com/Forums/openfoam-installation/148409-installation-without-root-access.html#post613420]
* [http://www.cfd-online.com/Forums/openfoam-installation/171478-foam-extend-3-1-rpmbuild-error.html]
* https://openfoamwiki.net/index.php/Installation/Linux/OpenFOAM-dev/Fedora
** Need to revise the instructions...

* [https://openfoamwiki.net/index.php/Installation/swak4Foam/Downloading]
** Need to revise and update

* https://github.com/wyldckat/evapVOFHardt/issues/2

* [http://www.cfd-online.com/Forums/openfoam-installation/167914-installing-swak4foam-openfoam-v3-0-a.html#post589256]

* [http://www.cfd-online.com/Forums/openfoam-installation/164312-parafoam-paraview-mesa-11-0-4-a.html#post578329]
** CentOS headless pvserver

* swak4Foam for OpenFOAM-dev: [http://www.cfd-online.com/Forums/openfoam-installation/166368-cannot-build-swak4foam-openfoam-dev.html#post586171]
** This doesn't solve it:
```
Quick hack:
[CODE]find Libraries/ -name "*.[CH]" -type f | xargs sed -i -e "s=DataEntry=Function1=g"
mv Libraries/swak4FoamParsers/makeSwakDataEntry.C Libraries/swak4FoamParsers/makeSwakFunction1.C
mv Libraries/swak4FoamParsers/swakDataEntry.C Libraries/swak4FoamParsers/swakFunction1.C
mv Libraries/swak4FoamParsers/swakDataEntry.H Libraries/swak4FoamParsers/swakFunction1.H
sed -i -e "s=DataEntry=Function1=g" Libraries/swak4FoamParsers/Make/files
[/CODE]
```

* swak4Foam bugs:
** Typo: "If you use aggessive optimization (O3 or so) and experience strange crahes while running with grovvyBC etc set SWAK_COMPILE_LEXER_OPTION to something like -O1"
** Dependency problem in swakLagrangianParser:
```
In file included from CloudValueExpressionDriver.C:37:0:
CloudValueExpressionDriver.H:65:45: fatal error: CloudValueExpressionParser.tab.hh: No such file or directory
compilation terminated.
/home/lubuntu/OpenFOAM/OpenFOAM-3.0.x/wmake/rules/General/transform:8: recipe for target 'Make/linux64GccDPInt32Opt/CloudValueExpressionDriver.o' failed
make: *** [Make/linux64GccDPInt32Opt/CloudValueExpressionDriver.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from CloudValuePluginFunction.C:38:0:
CloudValueExpressionDriver.H:65:45: fatal error: CloudValueExpressionParser.tab.hh: No such file or directory
compilation terminated.
/home/lubuntu/OpenFOAM/OpenFOAM-3.0.x/wmake/rules/General/transform:8: recipe for target 'Make/linux64GccDPInt32Opt/CloudValuePluginFunction.o' failed
make: *** [Make/linux64GccDPInt32Opt/CloudValuePluginFunction.o] Error 1
-e 
```



The ones below require some considerable time put into them and I'll only be able to address them when I get inspired to do so:

* [http://www.cfd-online.com/Forums/openfoam-installation/162762-oofem3-0-0-compilation-errors-intel-mpi-compiler-boost-1-59-0-a.html]
** Need to download trial version of Intel MPI...

* [http://www.cfd-online.com/Forums/openfoam-installation/157974-problem-installing-swak4foam.html]
** Also pretty sure this needs to be updated: http://openfoamwiki.net/index.php/Installation/swak4Foam/Downloading#swak4Foam_development_version_for_OpenFOAM_2.x_and_foam-extend_3.x
** [http://www.cfd-online.com/Forums/openfoam-installation/160121-swak4foam-openfoam-2-4-0-a.html]
*** Seriously need to add instructions for Python and other stuff...

* [http://www.cfd-online.com/Forums/openfoam-installation/98792-problems-installing-pyfoam-2.html#post570900]
** VTK 6.1 via EPEL on CentOS 7

* foam-extend, issues with libccmio 32-bit: [http://www.cfd-online.com/Forums/openfoam-installation/158667-problem-when-installing-foam-extend-1-6-a.html#post562068]
** It's a pretty annoying issue to fix... but essentially the problem is related to there being no rules for 32-bit on Linux...
** Mac patches has stuff for i386???

* [http://www.cfd-online.com/Forums/openfoam-installation/150640-dakota-6-1-installation-ubuntu-14-04-a.html#post554523]
** Dakota on Ubuntu...

* [http://www.cfd-online.com/Forums/openfoam/85702-installing-discretizer-2.html#post548809]
<code>
for a in *.rb; do for c in *.rb; do b=${a%.rb}; sed -i -e "s=require '"$b"'=require_relative '"$b"'=" $c; done; done
</code>

* Interesting details on Xorg:
** https://pleiades.ucsc.edu/hyades/OpenGL_on_Nvidia_K20
** http://www.openfoam.org/mantisbt/view.php?id=1808

* [http://www.cfd-online.com/Forums/openfoam-installation/147526-howto-optimize-openfoam-core-i7-cpu-using-extended-instruction-set.html#post529700]
** [http://en.wikipedia.org/wiki/Advanced_Vector_Extensions#Operating_system_support]
** AVX support is more complicated than expected...
*** Then again: https://software.intel.com/en-us/articles/using-avx-without-writing-avx-code

* [http://www.cfd-online.com/Forums/openfoam-installation/144476-foamyhexmeshtools-openfoam-2-3-0-a.html]
** I'm curious about this one...


===== TO-DO - General questions I want to answer to but will likely take a long time to get to it =====

# [http://www.cfd-online.com/Forums/openfoam-solving/126652-conjugate-heat-transfer-openfoam-4.html#post619140]
#* Need to check the planeWall2D case on OpenFOAM 4.0...
# [http://www.cfd-online.com/Forums/openfoam-solving/157077-porousinterfoam-permeable-wall-bc-should-used-2.html#post618081]
# [http://www.cfd-online.com/Forums/openfoam-solving/140435-problem-cyclicami-periodic-boundaries-inside-mrf-zone.html#post617669]
# [http://www.cfd-online.com/Forums/openfoam/167066-error-while-running-ibm-solver.html#post597629]
# [http://www.cfd-online.com/Forums/openfoam-programming-development/168461-error-compiling-new-drag-model.html#post595539]
# [http://www.cfd-online.com/Forums/openfoam-solving/165872-different-inlet-mediums-different-times.html#post598971]
# [http://www.cfd-online.com/Forums/openfoam-solving/98889-how-use-tablefile-bc.html#post599158]
# [http://www.cfd-online.com/Forums/openfoam-solving/158865-hronturekfsi3-foam-extend3-1-a-5.html#post599179]
# [http://www.cfd-online.com/Forums/openfoam-solving/58077-specifying-nonuniform-initial-condition-4.html#post596564]
# [http://www.cfd-online.com/Forums/openfoam-solving/167670-error-failed-determine-vertex-ring-while-using-dynamictopofvmesh.html#post596914]
# [http://www.cfd-online.com/Forums/openfoam-news-announcements-other/106881-solid-mechanics-solvers-added-openfoam-extend-2.html#post597482]
# [http://www.cfd-online.com/Forums/openfoam-solving/100325-problems-using-reconstructpar-case-involving-ami-2.html#post591883]
# [http://www.cfd-online.com/Forums/openfoam-post-processing/169193-how-read-fields-previous-time-steps-swak4foam.html#post595775]
# [http://www.cfd-online.com/Forums/openfoam/80493-particle-number-concentration-openfoam-2.html#post580387]
#* Related: [http://www.cfd-online.com/Forums/openfoam-post-processing/63124-sampling-lagrangian-data.html#post584620]
# [http://www.cfd-online.com/Forums/openfoam-programming-development/163903-fieldaverage-fails-continue-averaging-fields.html#post576870]
#* Bug that needs to be isolated and fixed...
# [http://www.cfd-online.com/Forums/openfoam-solving/114271-parallel-performance-chtmultiregionfoam.html#post577906]
#* Weird performance drop with chtMultiRegion solvers.
# [http://www.cfd-online.com/Forums/openfoam/146697-getting-started-openfoam.html#post575890]
#* Needs an update...
# [http://www.cfd-online.com/Forums/openfoam-solving/85412-artificial-high-velocities-interface-using-interfoam-2.html#post572176]
# [http://www.cfd-online.com/Forums/openfoam-meshing-utilities/113863-when-can-stitchmesh-used-2.html#post573847]
#* Missing tolerance dict, although the right step is to contribute this...
# [http://www.cfd-online.com/Forums/openfoam/126792-error-during-reconstructing-lagarangian-fields.html#post519560]
#* [http://www.cfd-online.com/Forums/openfoam/126792-error-during-reconstructing-lagarangian-fields.html#post500607]
#* Bug report for icoUncoupledKinematicParcelDyMFoam and... maybe this is already fixed in -dev...
# [http://www.cfd-online.com/Forums/openfoam/133470-openfoam-tutorial-problems-heatexchanger.html#post560124]
#* Still haven't figured out how to fix the planeWall2D case for 2.3.x...
#* Need to delete the field files that are present in the 0 folder, because they are not needed. Only the ones in the region folder are needed.
# [http://www.cfd-online.com/Forums/openfoam-post-processing/116371-sampledict-controldict-2.html#post560248]
#* [http://www.cfd-online.com/Forums/openfoam-post-processing/115953-probes-sensors-runtime.html#post559621]
# [http://www.cfd-online.com/Forums/openfoam/146796-dice-openfoam-gui-project.html#post543082]
#* Want to take a look into it...
# [http://www.cfd-online.com/Forums/openfoam-solving/151528-questions-dynamictopofvmesh-no-mesh-update.html#post541343]
#* http://www.cfd-online.com/Forums/openfoam-news-announcements-other/106881-solid-mechanics-solvers-added-openfoam-extend-2.html#post598378
# [http://www.cfd-online.com/Forums/openfoam-solving/94305-move-wall-refine-mesh-fluid-interface.html#post522508]
#* ACMI with dynamic mesh refinement and with dynamic motion...
# [http://www.cfd-online.com/Forums/openfoam-programming-development/143825-how-exploit-sgs-kinetic-energy-smagorinsky-model-les.html#post523857]
#* New utility for writing out SGS kinetic energy...
# [http://www.cfd-online.com/Forums/openfoam-programming-development/145864-how-locate-bug.html#post524469]
# [http://www.cfd-online.com/Forums/openfoam-meshing-snappyhexmesh/92039-snappyhexmesh-refinement-ncellsbetweenlevels.html#post508441]
# [http://www.cfd-online.com/Forums/openfoam-solving/139356-acmi-patch.html#post544865]
#* ACMI: this needs being looked into, since restarting the simulation seems to solve part of the problem...

These will take considerable time/effort to handle:
# [http://www.cfd-online.com/Forums/openfoam-solving/95697-problem-using-ami-13.html#post540052]
#* Testing how the AMI patch mesh can be morphed
# [http://www.cfd-online.com/Forums/openfoam-solving/140463-misterious-red-boxes.html#post506517]
#* Need to check if chtMultiRegion*Foam is accounting for conduction in the fluid region. Using a highly viscous fluid should give a better notion for this.
# [http://www.cfd-online.com/Forums/openfoam-solving/111926-questions-dynamictopofvmesh-3.html#post514642]
#* [http://www.cfd-online.com/Forums/openfoam-solving/111926-questions-dynamictopofvmesh-4.html#post515088]
# [http://www.cfd-online.com/Forums/openfoam/60683-pyfoam-15.html#post550024]


===== TO-DO - Mental notes regarding installation instructions =====

* [http://www.cfd-online.com/Forums/openfoam-installation/129700-error-building-paraview-3-12-0-centos-6-5-a.html#post475346]
** Strange bug in CMake... I think I got it in the past, but not sure how I solved it...
** Mental note: there is no hurry, since the forum member skipped to OpenFOAM 2.3.0 and is happily using it.
** Seems related: [http://www.cfd-online.com/Forums/openfoam-installation/121996-error-installing-openfoam-2-2-0-centos-6-4-a-2.html#post476541]
** Have to compare issue with this one: [http://www.cfd-online.com/Forums/openfoam-installation/135658-openfoam-2-3-0-installation-rhel-5-a.html#post495262]
* Running in parallel with the alias "of*" will not work properly, at least not if foamJob is used. Need to rely on the "prefs.sh" file instead, possibly for the local user.
** Example: [http://www.cfd-online.com/Forums/openfoam-installation/136477-inconsistency-detected-ld-so-2-3-0-ubuntu-14-04-a.html#post495126]
*** Still need to think what could be done here... although I don't even know how to reproduce the error :(
*** Seems to be related to a problem for when we want to run in parallel, because FOAM_SETTINGS is not propagating to foamExec


===== TO-DO - enGrid =====

* Note: Engrid 2.0 is already in development... best to focus on that instead...
* [http://www.cfd-online.com/Forums/engrid/136120-engrid-1-4-installation-issue-fedora-20-vtk.html#post495049]
* [http://www.cfd-online.com/Forums/engrid/137383-engrid-1-4-installation-problem-ubuntu-14-04-a.html]
** Need to update wiki regarding Ubuntu 14.04
* [http://www.cfd-online.com/Forums/engrid/130530-engrid-1-4-installation-problem.html#post489750]
** Need to update the instructions on the enGrid wiki.
** There are still some issues... [http://www.cfd-online.com/Forums/engrid/130530-engrid-1-4-installation-problem.html#post489811]
** [http://www.cfd-online.com/Forums/engrid/136120-engrid-1-4-installation-issue-fedora-20-vtk.html]
*** [http://www.cfd-online.com/Forums/openfoam-meshing-open/135798-meshing-cheap-idiots-opensource-windows-os.html]



==== Wiki related TODO's ====

* FAQ needed, but I still need to reproduce the error to get more details: [http://www.cfd-online.com/Forums/openfoam-installation/157138-having-problems-installing-openfoam-2-2-2-ubuntu-14-04-a.html#post556509]

* FAQ for sigFpe is needed: https://www.cfd-online.com/Forums/openfoam-solving/142404-segmentation-fault-when-using-reactingfoam-fluids.html#post646334

* Need to create a wiki page that explains how to clean up after the build is complete, so that the user can save space.
** And additional details on how to have a compact installation, if need be: [http://www.cfd-online.com/Forums/openfoam-installation/160122-minimize-disk-requirements.html#post566357]

* [http://openfoamwiki.net/index.php/Tecplot]
** Needs updating
** [http://www.cfd-online.com/Forums/openfoam-post-processing/91473-tecplot-360-2011-r2-preview-openfoam-data-loader-available-evaluation-2.html#post493166]
*** Instructions can be found there, and there is some additional info regarding how to open in Tecplot.

* These should be added somewhere on the wiki:
** http://www.cfd-online.com/Forums/openfoam-bugs/144722-error-dsmccloud-collisions-dsmcfoam.html#post520807
** http://www.cfd-online.com/Forums/openfoam-meshing-utilities/152060-my-layeradditionremoval-demo.html
** http://www.cfd-online.com/Forums/openfoam-programming-development/85450-acoustic-solver-openfoam-2.html#post546762

* http://openfoamwiki.net/index.php/Main_Tutorials needs revising...




==== Threads and posts I wish I could answer to ====

This threads and posts are those that I would like to answer to, but I won't be able to answer in the near future... probably not before 2017 :(

* [http://www.cfd-online.com/Forums/openfoam-solving/111926-questions-dynamictopofvmesh-3.html#post460627]
** [http://www.cfd-online.com/Forums/openfoam-solving/110813-mesquite-adaptive-mesh-refinement-coarsening-5.html]

* [http://www.cfd-online.com/Forums/openfoam-installation/113239-error-installing-swak4foam-5.html#post466025]
** The stand-by here is that some testing is needed to confirm this. Better wait for swak4Foam 0.3.0 to be released first.

* [http://www.cfd-online.com/Forums/openfoam-solving/123528-how-can-i-use-absoluteenthalpy-thermo-type-in2-2-1-a.html#post457076]

* [http://www.cfd-online.com/Forums/openfoam-bugs/94510-laplacian-tensor-tensor-seg-faults.html#post463684]

* To confirm if this happens on Linux or not: [http://www.cfd-online.com/Forums/openfoam-installation-windows-mac/114265-patches-compile-openfoam-2-2-mac-os-x-3.html#post438525]

* [http://www.cfd-online.com/Forums/engrid/127481-core-dump-engrid-machine-limitation.html#post467656]

* [http://www.cfd-online.com/Forums/openfoam-post-processing/126102-get-values-scalar-matrix.html#post468096]
** Need to figure out how to add to the sampling library, the ability to sample cellSet, faceSet and pointSet data.

* [http://www.cfd-online.com/Forums/paraview/125704-pvbatch-script-saving-animations-modifing-each-frame.html#post472520]

* [http://www.cfd-online.com/Forums/openfoam-solving/119231-how-map-fields-openfoam-using-utility.html#post469197]
** [http://www.cfd-online.com/Forums/openfoam/105787-mapfield-same-mesh-one-more-patch.html#post469198]

* [http://www.cfd-online.com/Forums/openfoam-programming-development/121114-foamtocgns-cgnstofoam-openfoam-2-1-1-a.html#post476157]

* [http://www.cfd-online.com/Forums/openfoam-post-processing/125447-fieldaverage-not-averaging.html#post481319]
** Requires creating a test case.

* [http://www.cfd-online.com/Forums/openfoam-paraview/131586-particle-tracking-particle-pathlines-paraview.html#post482828]
** [http://www.cfd-online.com/Forums/openfoam-paraview/82036-do-particle-tracking-paraview-2.html#post483718]

* [http://www.cfd-online.com/Forums/openfoam-bugs/75110-particles-not-hitting-wall.html#post499096]
** Requires creating a 3D case with a geometry and mesh that can lead to frozen particles...
*** Now available here: [http://www.cfd-online.com/Forums/openfoam-bugs/75110-particles-not-hitting-wall-2.html#post517949]

* [http://www.cfd-online.com/Forums/openfoam-installation/124754-problem-installing-swak4foam.html#post456509]

* [http://www.cfd-online.com/Forums/openfoam/105508-how-get-slice-out-my-foam-results.html#post422776]



=== Repositories that need to be updated/checked on each major version ===

* [https://github.com/wyldckat/wallShearStressLES]
* [https://github.com/wyldckat/solidMechanics]
* [https://github.com/wyldckat/localFoamToTecplot360]
* [https://github.com/wyldckat/forceDirCoeffs]
* [https://github.com/wyldckat/execFunctionObjects]
* [https://github.com/wyldckat/stitchMeshMultiPatch]
* [https://github.com/wyldckat/transientSimple]
* [https://github.com/wyldckat/wallHeatFluxIncompressible]
* [https://github.com/wyldckat/perturbU]
* [https://github.com/wyldckat/reconstruct-interpolate-fields]
* [https://github.com/wyldckat/IcoStructFoam]
* [https://github.com/wyldckat/libOpenSMOKE]
* [https://github.com/wyldckat/FluidStructureInteraction]
