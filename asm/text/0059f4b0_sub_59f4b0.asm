.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern unk_859948:byte
public sub_59f4b0
public loc_59f4f2
public loc_59f4f9
public loc_59f5a1
public loc_59f5a9
public loc_59f5b4
.text segment byte public use32 'CODE'
sub_59f4b0:
sub esp, 010h
push esi
mov esi, ecx
test byte ptr [esi + 040h], 020h
je near ptr loc_59f5b4
fld dword ptr [esi + 0158h]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
test ah, 041h
jnp near ptr loc_59f5b4
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov eax, dword ptr [esi + 0158h]
mov dword ptr [esp + 4], eax
je short loc_59f4f2
mov edx, eax
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_59f4f9
loc_59f4f2:
mov eax, dword ptr [esp + 4]
mov dword ptr [esi + 010h], eax
loc_59f4f9:
mov edx, dword ptr [esi]
push edi
push 1
mov ecx, esi
call dword ptr [edx + 010h]
lea eax, [esi + 044h]
mov edi, eax
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edi], eax
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [edi + 8], edx
lea edi, [esi + 05Ch]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], edx
lea ecx, [esi + 050h]
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov edi, ecx
mov dword ptr [edi], eax
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [edi + 8], edx
lea edi, [esi + 068h]
mov dword ptr [edi], eax
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], edx
pop edi
je short loc_59f5a9
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_59f5a1
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
mov ecx, esi
pop esi
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_59f5a1:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_59f5a9:
mov ecx, esi
pop esi
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_59f5b4:
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
