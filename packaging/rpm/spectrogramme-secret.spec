Name:           spectrogramme-secret
Version:        1.0.1
Release:        1%{?dist}
Summary:        Hide a picture or a text in the spectrogram of a sound
License:        MIT
URL:            https://github.com/glime32/spectrogramme-secret
Source0:        %{url}/archive/refs/tags/v%{version}.tar.gz#/%{name}-%{version}.tar.gz

BuildRequires:  gcc
BuildRequires:  make

%description
Hides a picture or a text in the spectrogram of a sound, and brings it back.
The command is "spectro".

%prep
%autosetup

%build
%set_build_flags
%make_build CFLAGS="$CFLAGS -std=c11"

%install
%make_install PREFIX=%{_prefix} BINDIR=%{_bindir}

%check
bash tests.sh

%files
%license LICENSE
%doc README.md README.fr.md
%{_bindir}/spectro

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 1.0.1-1
- First package
