.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9NativeTextureGetSize
public loc_4cd380
public loc_4cd39c
public loc_4cd3a9
public loc_4cd3d6
public loc_4cd3e2
public loc_4cd421
public loc_4cd42a
public loc_4cd432
public loc_4cd444
public loc_4cd44f
public loc_4cd460
public loc_4cd4a1
public loc_4cd4aa
public loc_4cd4ba
.text segment byte public use32 'CODE'
__rwD3D9NativeTextureGetSize:
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax]
sub esp, 028h
test eax, eax
jne short loc_4cd380
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [ecx], 054h
mov eax, 1
add esp, 028h
ret
loc_4cd380:
xor ecx, ecx
mov ch, byte ptr [eax + 023h]
test ch, 040h
mov dword ptr [esp + 030h], 064h
je short loc_4cd39c
mov dword ptr [esp + 030h], 0E4h
jmp short loc_4cd3a9
loc_4cd39c:
test ch, 020h
je short loc_4cd3a9
mov dword ptr [esp + 030h], 0464h
loc_4cd3a9:
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov cl, byte ptr [edx + eax*1 + 9]
push esi
lea esi, [edx + eax*1]
mov al, 0Fh
db 084h,0C8h ; test al, cl
mov cl, byte ptr [esi + 0Ah]
push edi
je near ptr loc_4cd444
mov edi, dword ptr [esi]
push ebx
xor ebx, ebx
db 084h,0C8h ; test al, cl
push ebp
je short loc_4cd3d6
mov ebp, 1
jmp short loc_4cd3e2
loc_4cd3d6:
mov eax, dword ptr [edi]
push edi
call dword ptr [eax + 034h]
mov ebp, eax
test ebp, ebp
je short loc_4cd432
loc_4cd3e2:
mov ecx, dword ptr [edi]
lea edx, [esp + 018h]
push edx
dec ebp
push ebp
push edi
call dword ptr [ecx + 044h]
mov eax, dword ptr [edi]
push 08010h
push 0
lea ecx, [esp + 018h]
push ecx
push ebp
push 0
push edi
call dword ptr [eax + 04Ch]
mov edx, dword ptr [edi]
push ebp
push 0
push edi
call dword ptr [edx + 050h]
test byte ptr [esi + 0Ah], 0F0h
je short loc_4cd421
mov eax, dword ptr [esp + 034h]
shr eax, 2
imul eax, dword ptr [esp + 010h]
jmp short loc_4cd42a
loc_4cd421:
mov eax, dword ptr [esp + 010h]
imul eax, dword ptr [esp + 034h]
loc_4cd42a:
test ebp, ebp
lea ebx, [ebx + eax*1 + 4]
jne short loc_4cd3e2
loc_4cd432:
mov ecx, dword ptr [esp + 040h]
lea eax, [ebx + ebx*2]
lea edx, [ecx + eax*2]
pop ebp
mov dword ptr [esp + 03Ch], edx
pop ebx
jmp short loc_4cd4ba
loc_4cd444:
db 084h,0C8h ; test al, cl
je short loc_4cd44f
mov edi, 1
jmp short loc_4cd460
loc_4cd44f:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 034h]
mov edi, eax
test edi, edi
je short loc_4cd4ba
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4cd460:
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
lea ecx, [esp + 010h]
push ecx
dec edi
push edi
push eax
call dword ptr [edx + 044h]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push 08010h
push 0
lea ecx, [esp + 010h]
push ecx
push edi
push eax
call dword ptr [edx + 04Ch]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push edi
push eax
call dword ptr [edx + 050h]
test byte ptr [esi + 0Ah], 0F0h
je short loc_4cd4a1
mov eax, dword ptr [esp + 02Ch]
shr eax, 2
imul eax, dword ptr [esp + 8]
jmp short loc_4cd4aa
loc_4cd4a1:
mov eax, dword ptr [esp + 8]
imul eax, dword ptr [esp + 02Ch]
loc_4cd4aa:
test edi, edi
mov ecx, dword ptr [esp + 038h]
lea edx, [ecx + eax*1 + 4]
mov dword ptr [esp + 038h], edx
jne short loc_4cd460
loc_4cd4ba:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
pop edi
mov dword ptr [eax], ecx
pop esi
mov eax, 1
add esp, 028h
ret
db 090h
.text ends
end
