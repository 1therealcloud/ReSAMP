.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rpBuildMeshAddTriangle
public loc_758c38
public loc_758c47
public loc_758c77
public loc_758c82
.text segment byte public use32 'CODE'
__rpBuildMeshAddTriangle:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
cmp eax, ecx
jb short loc_758c82
lea edi, [eax + eax*4 + 5]
push 01030502h
shl edi, 2
test eax, eax
push edi
je short loc_758c38
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 013Ch]
add esp, 0Ch
jmp short loc_758c47
loc_758c38:
mov edx, dword ptr ds:[_RwEngineInstance]
call dword ptr [edx + 0134h]
add esp, 8
loc_758c47:
test eax, eax
jne short loc_758c77
push edi
push 080000013h
mov dword ptr [esp + 010h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 014h], eax
lea eax, [esp + 010h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_758c77:
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi + 4]
lea ecx, [eax + 1]
mov dword ptr [esi], ecx
loc_758c82:
mov ecx, dword ptr [esp + 018h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
pop edi
mov dword ptr [eax + edx*4 + 8], ecx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 018h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 01Ch]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 2], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 020h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 4], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 024h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 0Ch], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 028h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 0Eh], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 02Ch]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 010h], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esp + 030h]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
mov word ptr [eax + edx*4 + 012h], cx
mov eax, dword ptr [esi + 4]
inc eax
mov dword ptr [esi + 4], eax
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
