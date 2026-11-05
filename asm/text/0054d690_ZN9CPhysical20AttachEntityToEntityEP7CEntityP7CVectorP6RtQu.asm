.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtQuatConvertFromMatrix:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag:near
extern _eh_handler_54d690:near
extern sub_411a80:near
extern sub_546ff0:near
public _ZN9CPhysical20AttachEntityToEntityEP7CEntityP7CVectorP6RtQuat
public loc_54d6c4
public loc_54d6ee
public loc_54d732
public loc_54d755
public loc_54d761
public loc_54d764
public loc_54d7d2
public loc_54d7fb
public loc_54d868
public loc_54d877
public loc_54d8b3
public loc_54d8c5
public loc_54d8c8
public loc_54d8de
public loc_54d905
.text segment byte public use32 'CODE'
_ZN9CPhysical20AttachEntityToEntityEP7CEntityP7CVectorP6RtQuat:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_54d690
push eax
mov dword ptr fs:[0], esp
sub esp, 0D0h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 0ECh]
xor ebx, ebx
cmp edi, ebx
mov esi, ecx
jne short loc_54d6c4
xor eax, eax
jmp near ptr loc_54d905
loc_54d6c4:
push ebp
lea ebp, [esi + 0FCh]
push ebp
mov ecx, edi
mov dword ptr [ebp], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
cmp dword ptr [edi + 014h], ebx
jne short loc_54d6ee
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_54d6ee:
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [esp + 014h]
call near ptr _ZN7CMatrixC2ERKS_
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
mov dword ptr [esp + 0E8h], ebx
jne short loc_54d732
cmp word ptr [edi + 022h], 0212h
jne short loc_54d732
mov eax, dword ptr [edi + 0698h]
cmp eax, ebx
je short loc_54d732
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 014h]
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
loc_54d732:
mov eax, dword ptr [esp + 0F4h]
cmp eax, ebx
je short loc_54d755
mov ecx, dword ptr [eax]
lea edx, [esi + 0100h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
jmp short loc_54d7d2
loc_54d755:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_54d761
add eax, 030h
jmp short loc_54d764
loc_54d761:
lea eax, [esi + 4]
loc_54d764:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 048h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 044h]
fld dword ptr [eax]
fsub dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fld dword ptr [esp + 018h]
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 0100h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esi + 0104h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fld dword ptr [esp + 034h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esi + 0108h]
fstp st(0)
fstp st(0)
fstp st(0)
loc_54d7d2:
mov eax, dword ptr [esp + 0F8h]
cmp eax, ebx
je short loc_54d7fb
mov edx, dword ptr [eax]
lea ecx, [esi + 0118h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
jmp short loc_54d868
loc_54d7fb:
mov dword ptr [esp + 098h], ebx
mov dword ptr [esp + 09Ch], ebx
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 014h]
push edx
mov byte ptr [esp + 0F0h], 1
call near ptr _Z6InvertRK7CMatrixRS_
mov eax, dword ptr [esi + 014h]
add esp, 8
push eax
lea ecx, [esp + 05Ch]
call near ptr sub_411a80
lea eax, [esp + 0A0h]
push eax
lea ecx, [esp + 05Ch]
call near ptr _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag
lea ecx, [esp + 0A0h]
push ecx
lea edx, [esi + 0118h]
push edx
call near ptr _RtQuatConvertFromMatrix
add esp, 8
lea ecx, [esp + 058h]
mov byte ptr [esp + 0E8h], bl
call near ptr _ZN7CMatrixD2Ev
loc_54d868:
mov eax, dword ptr [esi + 040h]
test al, 4
je short loc_54d877
and eax, 0FFFFFFF7h
mov dword ptr [esi + 040h], eax
jmp short loc_54d8b3
loc_54d877:
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
jbe short loc_54d8b3
cmp cl, 5
jae short loc_54d8b3
test byte ptr [edi + 040h], 4
je short loc_54d8b3
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_54d8b3
test al, 040h
jne short loc_54d8b3
or eax, 4
mov dword ptr [esi + 040h], eax
mov eax, 047C34FF3h
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 090h], eax
loc_54d8b3:
test byte ptr [esi + 040h], 040h
je short loc_54d8de
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_54d8c5
add eax, 030h
jmp short loc_54d8c8
loc_54d8c5:
lea eax, [esi + 4]
loc_54d8c8:
mov ecx, dword ptr [eax]
lea edx, [esi + 010Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
loc_54d8de:
mov ecx, dword ptr [ebp]
mov dword ptr [esi + 0128h], ecx
mov ecx, esi
call near ptr sub_546ff0
lea ecx, [esp + 010h]
mov dword ptr [esp + 0E8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, edi
pop ebp
loc_54d905:
mov ecx, dword ptr [esp + 0DCh]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0DCh
ret 0Ch
db 090h
.text ends
end
