# Copyright 2022-2024 Gianni Bombelli <bombo82@giannibombelli.it>
# Distributed under the terms of the GNU General Public License as published by the Free Software Foundation;
# either version 2 of the License, or (at your option) any later version.

EAPI=8

inherit desktop wrapper

DESCRIPTION="Fast & powerful cross-platform .NET IDE"
HOMEPAGE="https://www.jetbrains.com/rider/"
SIMPLE_NAME="Rider"
MY_PN="rider"
SRC_URI_PATH="rider"
SRC_URI_PN="JetBrains.Rider"
SRC_URI="https://download.jetbrains.com/${SRC_URI_PATH}/${SRC_URI_PN}-${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/JetBrains Rider-${PV}"
LICENSE="
	|| ( jetbrains_business-4.3 jetbrains_non-commercial-3.0 jetbrains_individual-4.4 jetbrains_educational-4.2 jetbrains_classroom-4.3 jetbrains_opensource-4.3 )
	Apache-2.0 Apache-2.0-with-LLVM-exceptions Boost-1.0 BSD BSD-2 CC0-1.0 CC-BY-2.5 CC-BY-4.0 CDDL-1.1 codehaus CPL-1.0 EPL-1.0
	EPL-2.0 GPL-2-with-classpath-exception ISC JDOM JSON LGPL-2.1 LGPL-3 microsoft_expression-blend-sdk-4.0
	microsoft_net-library microsoft_sqlserver-data-tier-application-framework microsoft_sqlserver-system-clr-types-2022
	microsoft_windows-api-code-pack microsoft_windows-sdk-10 MIT MPL-2.0 Ms-PL Ms-RL OFL-1.1 public-domain redocly unicode
	Unlicense UPL-1.0 W3C yFiles ZLIB
"
SLOT="0"
VER="$(ver_cut 1-2)"
KEYWORDS="~amd64"
RESTRICT="bindist mirror splitdebug strip"
QA_PREBUILT="opt/${P}/*"
RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/libdbusmenu
	dev-libs/libpcre2
	dev-libs/nspr
	dev-libs/nss
	|| (
		dev-libs/openssl-compat:3
		dev-libs/openssl:0/3
	)
	dev-libs/wayland
	|| (
		dev-util/lttng-ust-compat:0/2.12
		dev-util/lttng-ust:0/2.12
	)
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/freetype:2
	media-libs/libglvnd
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	|| (
		sys-apps/systemd
		sys-apps/systemd-utils[udev]
	)
	sys-libs/glibc
	sys-libs/pam
	sys-process/audit
	virtual/zlib:=
	x11-libs/cairo
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXcursor
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libXtst
	x11-libs/libXxf86vm
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
"

src_prepare() {
	default

	rm -rv ./plugins/cidr-debugger-plugin/bin/gdb/linux/aarch64 || die
	rm -rv ./plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64 || die
	rm -rv ./plugins/profiler-asyncOne-plugin/lib/async-profiler/aarch64 || die
}

src_install() {
	local dir="/opt/${P}"

	insinto "${dir}"
	doins -r *
	fperms 755 "${dir}"/bin/{format.sh,fsnotifier,inspect.sh,jetbrains_client.sh,ltedit.sh,remote-dev-server,remote-dev-server.sh,restarter,rider,rider.sh}
	fperms 755 "${dir}"/jbr/bin/{java,javac,javadoc,jcmd,jdb,jfr,jhsdb,jinfo,jmap,jps,jrunscript,jstack,jstat,jwebserver,keytool,rmiregistry,serialver}
	fperms 755 "${dir}"/jbr/lib/{jexec,jspawnhelper}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/clang-format
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/crossgen2/crossgen2
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/{dnx,dotnet}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/packs/Microsoft.NETCore.App.Host.linux-x64/10.0.15/runtimes/linux-x64/native/{apphost,singlefilehost}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/sdk/10.0.404/AppHostTemplate/apphost
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/sdk/10.0.404/MSBuild
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/sdk/10.0.404/Roslyn/bincore/{csc,vbc,VBCSCompiler}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.15/createdump
	fperms 755 "${dir}"/lib/ReSharperHost/linux-x64/{jb_zip_unarchiver,JetBrains.Debugger.Worker,JetBrains.ProcessEnumerator.Worker,Rider.Backend,Rider.BackendHost,Rider.LightweightBackend}
	fperms 755 "${dir}"/lib/ReSharperHost/{Rider.Backend.sh,runtime-dotnet.sh}
	fperms 755 "${dir}"/plugins/air-plugin/air-session/linux-x86_64/{air-ide,air-session}
	fperms 755 "${dir}"/plugins/chromeConnect/bin/chrome-devtools
	fperms 755 "${dir}"/plugins/cidr-debugger-plugin/bin/gdb/linux/x64/bin/{addr2line,ar,as,c++filt,coffdump,dlltool,dllwrap,elfedit,gcore,gdb,gdb-add-index,gdbserver,gp-archive,gp-collect-app,gp-display-html,gp-display-src,gp-display-text,gprof,gprofng,gprofng-archive,gprofng-collect-app,gprofng-display-html,gprofng-display-src,gprofng-display-text,gstack,ld,ld.bfd,nm,objcopy,objdump,ranlib,readelf,size,srconv,strings,strip,sysdump}
	fperms 755 "${dir}"/plugins/cidr-debugger-plugin/bin/gdb/linux/x64/x86_64-pc-linux-gnu/bin/{ar,as,dlltool,ld,ld.bfd,nm,objcopy,objdump,ranlib,readelf,strip}
	fperms 755 "${dir}"/plugins/cidr-debugger-plugin/bin/lldb/linux/x64/bin/{lldb,lldb-argdumper,lldb-dap,LLDBFrontend,lldb-server}
	fperms 755 "${dir}"/plugins/cidr-debugger-plugin/bin/lldb/linux/x64/lib/xml2Conf.sh
	fperms 755 "${dir}"/plugins/cmake/bin/cmake/linux/x64/bin/{cmake,cpack,ctest}
	fperms 755 "${dir}"/plugins/cmake/bin/cmake/linux/x64/share/cmake-4.4/Modules/Compiler/XL-Fortran/cpp
	fperms 755 "${dir}"/plugins/cmake/bin/cmake/linux/x64/share/cmake-4.4/Modules/Internal/CPack/CPack.STGZ_Header.sh.in
	fperms 755 "${dir}"/plugins/cmake/bin/cmake/linux/x64/share/cmake-4.4/Modules/Platform/AIX/ExportImportList
	fperms 755 "${dir}"/plugins/cmake/bin/cmake/linux/x64/share/cmake-4.4/Modules/{Squish4RunTestCase.sh,SquishRunTestCase.sh}
	fperms 755 "${dir}"/plugins/dotCommon/DotFiles/linux-x64/{JetBrains.Dpa.DiagnosticPortsMonitor,JetBrains.Profiler.PdbServer}
	fperms 755 "${dir}"/lib/ijent/{ijent-aarch64-unknown-linux-musl-release,ijent-x86_64-unknown-linux-musl-release}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-arm64/{jb_zip_unarchiver,JetBrains.Debugger.Worker,JetBrains.ProcessEnumerator.Worker,Rider.Backend,Rider.LightweightBackend}
	fperms 755 "${dir}"/lib/ReSharperHost/linux-arm/jb_zip_unarchiver
	fperms 755 "${dir}"/lib/ReSharperHost/linux-musl-arm64/jb_zip_unarchiver
	fperms 755 "${dir}"/lib/ReSharperHost/linux-musl-arm/jb_zip_unarchiver
	fperms 755 "${dir}"/lib/ReSharperHost/linux-musl-x64/jb_zip_unarchiver
	fperms 755 "${dir}"/lib/ReSharperHost/macos-arm64/{jb_zip_unarchiver,JetBrains.Debugger.Worker,JetBrains.ProcessEnumerator.Worker,Rider.Backend,Rider.LightweightBackend}
	fperms 755 "${dir}"/lib/ReSharperHost/macos-x64/{jb_zip_unarchiver,JetBrains.Debugger.Worker,JetBrains.ProcessEnumerator.Worker,Rider.Backend,Rider.LightweightBackend}
	fperms 755 "${dir}"/lib/ReSharperHost/tools/dotnet-stack/any/shims/osx-x64/dotnet-stack
	fperms 755 "${dir}"/plugins/gateway-plugin/lib/remote-dev-workers/{remote-dev-worker-darwin-amd64,remote-dev-worker-darwin-arm64,remote-dev-worker-linux-amd64,remote-dev-worker-linux-arm64,remote-dev-worker-windows-amd64.exe,remote-dev-worker-windows-arm64.exe}
	fperms 755 "${dir}"/plugins/jcef-plugin/jcef/{cef_server,chrome-sandbox,jcef_helper}
	fperms 755 "${dir}"/plugins/remote-dev-server/bin/launcher.sh
	fperms 755 "${dir}"/plugins/remote-dev-server/selfcontained/bin/{xkbcomp,Xvfb}
	fperms 755 "${dir}"/plugins/rider-plugins-renderdoc/runtime/linux-x86_64/RenderDocHost
	fperms 755 "${dir}"/plugins/tailwindcss/server/bin/tailwindcss-language-server
	fperms 755 "${dir}"/tools/profiler/{dotMemory.sh,dotTrace.sh}

	make_wrapper "${PN}" "${dir}"/bin/"${MY_PN}"
	newicon bin/"${MY_PN}".svg "${PN}".svg
	make_desktop_entry "${PN}" "${SIMPLE_NAME} ${VER}" "${PN}" "Development;IDE;"

	# recommended by: https://confluence.jetbrains.com/display/IDEADEV/Inotify+Watches+Limit
	dodir /usr/lib/sysctl.d/
	echo "fs.inotify.max_user_watches = 524288" > "${D}/usr/lib/sysctl.d/30-${PN}-inotify-watches.conf" || die
}
