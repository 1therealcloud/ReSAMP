.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv:near
extern _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv:near
extern sub_72e620:near
public sub_537450
public loc_537471
public loc_537489
public loc_5374a0
.text segment byte public use32 'CODE'
sub_537450:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp al, 6
sete bl
test bl, bl
je short loc_537471
call near ptr _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv
loc_537471:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr sub_72e620
add esp, 4
test bl, bl
mov esi, eax
je short loc_537489
call near ptr _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
loc_537489:
test esi, esi
je short loc_5374a0
mov ecx, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
push esi
call dword ptr [edx + 040h]
pop edi
pop esi
mov al, 1
pop ebx
ret
loc_5374a0:
pop edi
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
