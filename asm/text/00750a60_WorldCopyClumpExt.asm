.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldAddClump:near
extern unk_c925ac:byte
public _WorldCopyClumpExt
public loc_750a84
.text segment byte public use32 'CODE'
_WorldCopyClumpExt:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c925ac]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_750a84
push esi
mov esi, dword ptr [esp + 8]
push esi
push eax
call near ptr _RpWorldAddClump
add esp, 8
mov eax, esi
pop esi
ret
loc_750a84:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
