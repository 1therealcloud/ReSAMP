.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern _ZN7CWanted19nMaximumWantedLevelE:byte
public _ZN7CWanted21SetMaximumWantedLevelEi
public loc_561e84
public loc_561e99
public loc_561eae
public loc_561ec3
public loc_561ed8
public loc_561eed
public loc_561f02
public loc_561f0e
public loc_561f10
.text segment byte public use32 'CODE'
_ZN7CWanted21SetMaximumWantedLevelEi:
mov eax, dword ptr [esp + 4]
cmp eax, 6
db 0Fh,087h,091h,00h,00h,00h ; ja 0x561f0e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x561f10]
dd offset loc_561f10
loc_561e84:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 1
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 073h
ret
loc_561e99:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 2
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 016Dh
ret
loc_561eae:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 3
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 036Bh
ret
loc_561ec3:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 4
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 0708h
ret
loc_561ed8:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 5
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 0DACh
ret
loc_561eed:
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], 6
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], 01AF4h
ret
loc_561f02:
xor eax, eax
mov dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE], eax
mov dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE], eax
loc_561f0e:
ret
nop
loc_561f10:
dd offset loc_561f02
dd offset loc_561e84
dd offset loc_561e99
dd offset loc_561eae
dd offset loc_561ec3
dd offset loc_561ed8
dd offset loc_561eed
nop
nop
nop
nop
.text ends
end
