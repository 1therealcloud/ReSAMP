.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted14SetWantedLevelEi:near
extern _ZN7CWanted17UpdateWantedLevelEv:near
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern _ZN7CWanted21SetMaximumWantedLevelEi:near
public _ZN7CWanted16CheatWantedLevelEi
public loc_562559
.text segment byte public use32 'CODE'
_ZN7CWanted16CheatWantedLevelEi:
mov eax, dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
cmp ecx, eax
jle short loc_562559
push ecx
call near ptr _ZN7CWanted21SetMaximumWantedLevelEi
add esp, 4
loc_562559:
push ecx
mov ecx, esi
call near ptr _ZN7CWanted14SetWantedLevelEi
mov ecx, esi
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
