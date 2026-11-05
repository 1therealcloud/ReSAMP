.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpD3D9SkinVertexShaderBeginCallBack
public loc_7cb1c1
public loc_7cb1ca
public loc_7cb1d3
public loc_7cb217
public loc_7cb225
public loc_7cb231
.text segment byte public use32 'CODE'
__rpD3D9SkinVertexShaderBeginCallBack:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [esi], 0
mov eax, dword ptr [eax + 018h]
mov dl, byte ptr [esi + 1]
mov ecx, dword ptr [eax + 8]
mov al, byte ptr [eax + 01Ch]
shl al, 4
xor dl, al
and dl, 0Fh
xor dl, al
test cl, 8
mov byte ptr [esi + 1], dl
je short loc_7cb1c1
or byte ptr [esi + 2], 010h
loc_7cb1c1:
test cl, 010h
je short loc_7cb1ca
or byte ptr [esi + 2], 060h
loc_7cb1ca:
test cl, 040h
je short loc_7cb1d3
or byte ptr [esi + 2], 080h
loc_7cb1d3:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 010h]
push eax
push 0Eh
call dword ptr [ecx + 024h]
mov eax, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_7cb231
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 8]
push edx
push 010h
call dword ptr [eax + 024h]
mov eax, dword ptr [esp + 010h]
add esp, 8
dec eax
je short loc_7cb225
dec eax
je short loc_7cb217
dec eax
jne short loc_7cb231
mov al, byte ptr [esi + 3]
or al, 3
mov byte ptr [esi + 3], al
pop esi
ret
loc_7cb217:
mov cl, byte ptr [esi + 3]
and cl, 0FEh
or cl, 2
mov byte ptr [esi + 3], cl
pop esi
ret
loc_7cb225:
mov dl, byte ptr [esi + 3]
and dl, 0FDh
or dl, 1
mov byte ptr [esi + 3], dl
loc_7cb231:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
