.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern _ZN7CWanted19nMaximumWantedLevelE:byte
extern unk_b7cb8c:byte
public _ZN7CWanted25InitialiseStaticVariablesEv
.text segment byte public use32 'CODE'
_ZN7CWanted25InitialiseStaticVariablesEv:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 6
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 023F0h
mov byte ptr ds:[unk_b7cb8c], 0
ret
db 090h,090h,090h,090h
.text ends
end
