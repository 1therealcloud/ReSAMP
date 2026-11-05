.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpSkinDeinitialize:near
extern __rpSkinInitialize:near
extern unk_c978a8:byte
public _RpSkinGeometrySetSkin
public loc_7c7583
public loc_7c75a0
.text segment byte public use32 'CODE'
_RpSkinGeometrySetSkin:
mov eax, dword ptr ds:[unk_c978a8]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [eax + esi*1]
cmp edi, eax
je short loc_7c75a0
test eax, eax
je short loc_7c7583
push esi
call near ptr __rpSkinDeinitialize
add esp, 4
loc_7c7583:
mov ecx, dword ptr ds:[unk_c978a8]
test edi, edi
mov dword ptr [ecx + esi*1], edi
je short loc_7c75a0
push esi
call near ptr __rpSkinInitialize
add esp, 4
test eax, eax
jne short loc_7c75a0
pop edi
pop esi
ret
loc_7c75a0:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
