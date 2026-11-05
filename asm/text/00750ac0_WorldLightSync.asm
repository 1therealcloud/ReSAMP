.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z8_rwerroriz:near
extern unk_c9259c:byte
extern unk_c925b0:byte
public _WorldLightSync
public loc_750b22
public loc_750b68
public loc_750bed
public loc_750c39
public loc_750c3e
public loc_750c4f
public loc_750c7e
public loc_750c93
public loc_750cb6
.text segment byte public use32 'CODE'
_WorldLightSync:
mov eax, dword ptr ds:[unk_c925b0]
sub esp, 0128h
push ebp
mov ebp, dword ptr [esp + 0130h]
push esi
push ebp
lea esi, [eax + ebp*1]
call dword ptr [esi + 4]
add esp, 4
test eax, eax
je near ptr loc_750c93
cmp byte ptr [ebp + 1], 080h
jb near ptr loc_750cb6
mov esi, dword ptr [esi]
mov eax, dword ptr [ebp + 4]
test esi, esi
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 02Ch], eax
je near ptr loc_750cb6
test eax, eax
je near ptr loc_750cb6
mov esi, dword ptr [ebp + 02Ch]
mov ecx, dword ptr [ebp + 014h]
push ebx
push edi
lea edi, [ebp + 02Ch]
xor ebx, ebx
cmp esi, edi
mov dword ptr [esp + 010h], ecx
je short loc_750b68
loc_750b22:
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
mov dword ptr [edx], ecx
push eax
mov edx, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
cmp esi, edi
jne short loc_750b22
mov eax, dword ptr [esp + 034h]
loc_750b68:
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
add eax, 030h
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [eax]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
mov ecx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
mov esi, dword ptr [ecx + 01Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
loc_750bed:
mov ecx, dword ptr [esi]
test ecx, ecx
jge short loc_750c4f
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
push 030507h
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0144h]
lea ecx, [esi + 040h]
mov dword ptr [eax + 014h], esi
mov dword ptr [eax + 8], ebp
add esp, 8
mov edx, dword ptr [ecx]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], edx
mov edx, dword ptr [ecx]
mov dword ptr [edx + 4], eax
mov dword ptr [ecx], eax
mov edx, dword ptr [edi]
lea ecx, [eax + 0Ch]
mov dword ptr [eax + 010h], edi
mov dword ptr [ecx], edx
mov eax, dword ptr [edi]
mov dword ptr [eax + 4], ecx
mov dword ptr [edi], ecx
loc_750c39:
mov esi, dword ptr [esp + ebx*4 + 038h]
dec ebx
loc_750c3e:
test ebx, ebx
jge short loc_750bed
pop edi
pop ebx
mov eax, ebp
pop esi
pop ebp
add esp, 0128h
ret
loc_750c4f:
fld dword ptr [esp + ecx*1 + 020h]
fcomp dword ptr [esi + 010h]
mov edx, esi
fnstsw ax
test ah, 5
jp short loc_750c7e
mov ecx, dword ptr [edx]
mov esi, dword ptr [esi + 8]
fld dword ptr [esp + ecx*1 + 014h]
fcomp dword ptr [edx + 014h]
fnstsw ax
and eax, 04100h
jne short loc_750c3e
mov edx, dword ptr [edx + 0Ch]
inc ebx
mov dword ptr [esp + ebx*4 + 038h], edx
jmp short loc_750c3e
loc_750c7e:
fld dword ptr [esp + ecx*1 + 014h]
fcomp dword ptr [esi + 014h]
fnstsw ax
and eax, 04100h
jne short loc_750c39
mov esi, dword ptr [esi + 0Ch]
jmp short loc_750c3e
loc_750c93:
push 080000016h
mov dword ptr [esp + 028h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 028h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_750cb6:
mov eax, ebp
pop esi
pop ebp
add esp, 0128h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
