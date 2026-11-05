.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern aInternalErro_3:byte
extern aInternalErro_4:byte
extern aInternalErro_5:byte
extern aInternalErro_6:byte
extern aInternalErrorC:byte
extern aVariableSUsedW:byte
extern sub_785538:near
extern sub_7899a1:near
public sub_789e5c
public loc_789e73
public loc_789e87
public loc_789e8e
public loc_789ea2
public loc_789ead
public loc_789eca
public loc_789ed5
public loc_789ee5
public loc_789ee8
public loc_789ef6
public loc_789f07
public loc_789f11
public loc_789f28
public loc_789f40
public loc_789f50
public loc_789f61
public loc_789f67
public loc_789f72
public loc_789f7e
public loc_789f8c
public loc_789fa5
public loc_789fb0
public loc_78a00d
public loc_78a01d
public loc_78a020
public loc_78a025
public loc_78a038
public loc_78a04b
public loc_78a05e
public loc_78a08a
public loc_78a090
public loc_78a09b
public loc_78a0a2
public loc_78a0bb
public loc_78a0bd
.text segment byte public use32 'CODE'
sub_789e5c:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
xor ebx, ebx
xor ecx, ecx
cmp dword ptr [esi + 4], ebx
push edi
mov dword ptr [ebp - 8], ebx
jbe short loc_789e87
loc_789e73:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
or dword ptr [eax + 028h], 0FFFFFFFFh
or dword ptr [eax + 024h], 0FFFFFFFFh
inc ecx
cmp ecx, dword ptr [esi + 4]
jb short loc_789e73
loc_789e87:
xor ecx, ecx
cmp dword ptr [esi + 8], ebx
jbe short loc_789ea2
loc_789e8e:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
or dword ptr [eax + 038h], 0FFFFFFFFh
or dword ptr [eax + 02Ch], 0FFFFFFFFh
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_789e8e
loc_789ea2:
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe near ptr loc_789f7e
loc_789ead:
mov eax, dword ptr [esi + 018h]
mov ebx, dword ptr [eax + edi*4]
mov ecx, ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_789f72
and dword ptr [ebp - 4], eax
cmp dword ptr [ebx + 4], eax
jbe short loc_789f07
loc_789eca:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + ecx*4]
jmp short loc_789ee8
loc_789ed5:
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp edi, dword ptr [ecx + 028h]
jae short loc_789ee5
mov dword ptr [ecx + 028h], edi
loc_789ee5:
mov eax, dword ptr [eax + 4]
loc_789ee8:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 038h]
jae short loc_789ef6
mov dword ptr [eax + 038h], edi
loc_789ef6:
cmp dword ptr [eax + 4], -1
jne short loc_789ed5
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 4]
jb short loc_789eca
loc_789f07:
and dword ptr [ebp - 4], 0
cmp dword ptr [ebx + 0Ch], 0
jbe short loc_789f72
loc_789f11:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 02Ch]
jae short loc_789f28
mov dword ptr [eax + 02Ch], edi
loc_789f28:
cmp dword ptr [eax + 4], -1
je short loc_789f67
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp edi, dword ptr [ecx + 024h]
jae short loc_789f50
mov dword ptr [ecx + 024h], edi
jmp short loc_789f50
loc_789f40:
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp edi, dword ptr [ecx + 028h]
jae short loc_789f50
mov dword ptr [ecx + 028h], edi
loc_789f50:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 4]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 038h]
jae short loc_789f61
mov dword ptr [eax + 038h], edi
loc_789f61:
cmp dword ptr [eax + 4], -1
jne short loc_789f40
loc_789f67:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_789f11
loc_789f72:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb near ptr loc_789ead
xor ebx, ebx
loc_789f7e:
xor edi, edi
cmp dword ptr [esi + 8], ebx
mov dword ptr [ebp - 0Ch], edi
jbe near ptr loc_78a0bb
loc_789f8c:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ecx + 028h]
cmp edx, dword ptr [eax + 038h]
jae short loc_789fa5
mov dword ptr [eax + 038h], edx
loc_789fa5:
mov edx, dword ptr [ecx + 024h]
cmp edx, dword ptr [eax + 02Ch]
jae short loc_789fb0
mov dword ptr [eax + 02Ch], edx
loc_789fb0:
mov ecx, dword ptr [ecx + 4]
mov dword ptr [ebp - 4], ecx
and dword ptr [ebp - 4], 8
jne short loc_78a025
mov edx, dword ptr [eax + 038h]
cmp edx, -1
je short loc_78a025
cmp edx, dword ptr [eax + 02Ch]
ja short loc_78a025
mov edi, dword ptr [eax + 044h]
cmp edi, ebx
je short loc_78a00d
cmp dword ptr [edi + 4], 5
jne short loc_78a00d
mov eax, dword ptr [edi + 014h]
cmp eax, ebx
je short loc_78a00d
cmp dword ptr [eax + 4], 2
jne short loc_78a00d
cmp dword ptr [edi + 028h], ebx
jne short loc_78a020
push dword ptr [eax + 018h]
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edx*4]
push offset aVariableSUsedW
push 0FA0h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
mov dword ptr [edi + 028h], 1
jmp short loc_78a01d
loc_78a00d:
push dword ptr [ebp - 0Ch]
push offset aInternalErro_3
push ebx
push ebx
push esi
call near ptr sub_7899a1
loc_78a01d:
add esp, 014h
loc_78a020:
mov edi, dword ptr [ebp - 0Ch]
jmp short loc_78a09b
loc_78a025:
test cl, 010h
je short loc_78a038
cmp dword ptr [eax + 02Ch], -1
jne short loc_78a038
push edi
push offset aInternalErro_4
jmp short loc_78a090
loc_78a038:
test cl, 2
jne short loc_78a04b
cmp dword ptr [eax + 02Ch], -1
je short loc_78a04b
push edi
push offset aInternalErrorC
jmp short loc_78a090
loc_78a04b:
test cl, 5
jne short loc_78a05e
cmp dword ptr [eax + 038h], -1
je short loc_78a05e
push edi
push offset aInternalErro_5
jmp short loc_78a090
loc_78a05e:
cmp dword ptr [esi + 03Ch], ebx
je short loc_78a0a2
test cl, 090h
jne short loc_78a0a2
cmp dword ptr [eax + 038h], -1
jne short loc_78a0a2
cmp dword ptr [ebp - 4], ebx
jne short loc_78a08a
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je short loc_78a0a2
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78a0a2
loc_78a08a:
push edi
push offset aInternalErro_6
loc_78a090:
push ebx
push ebx
push esi
call near ptr sub_7899a1
add esp, 014h
loc_78a09b:
mov dword ptr [ebp - 8], 1
loc_78a0a2:
inc edi
cmp edi, dword ptr [esi + 8]
mov dword ptr [ebp - 0Ch], edi
jb near ptr loc_789f8c
cmp dword ptr [ebp - 8], ebx
je short loc_78a0bb
mov eax, 080004005h
jmp short loc_78a0bd
loc_78a0bb:
xor eax, eax
loc_78a0bd:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
