.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
public _Z16FindHeadRadiusCBP8RwObjectPv
public loc_4c6d74
.text segment byte public use32 'CODE'
_Z16FindHeadRadiusCBP8RwObjectPv:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 04Ch], 2
je short loc_4c6d74
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_4c6d74:
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
