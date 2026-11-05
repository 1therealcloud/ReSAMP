.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted14SetWantedLevelEi:near
public _ZN7CWanted20SetWantedLevelNoDropEi
public loc_562583
public loc_562594
.text segment byte public use32 'CODE'
_ZN7CWanted20SetWantedLevelNoDropEi:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
cmp dword ptr [esi + 02Ch], eax
jge short loc_562583
push eax
mov ecx, esi
call near ptr _ZN7CWanted14SetWantedLevelEi
loc_562583:
mov eax, dword ptr [esp + 8]
cmp eax, dword ptr [esi + 02Ch]
jle short loc_562594
push eax
mov ecx, esi
call near ptr _ZN7CWanted14SetWantedLevelEi
loc_562594:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
