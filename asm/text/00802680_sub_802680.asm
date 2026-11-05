.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public sub_802680
public loc_8026a1
public loc_8026d0
.text segment byte public use32 'CODE'
sub_802680:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea esi, [ecx + eax*1 + 0Ch]
test edi, edi
je short loc_8026d0
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
loc_8026a1:
xor edx, edx
add eax, 4
mov dl, byte ptr [ecx]
add ecx, 4
mov dl, byte ptr [edx + esi*1]
mov byte ptr [eax - 4], dl
xor edx, edx
mov dl, byte ptr [ecx - 3]
mov dl, byte ptr [edx + esi*1]
mov byte ptr [eax - 3], dl
xor edx, edx
mov dl, byte ptr [ecx - 2]
dec edi
mov dl, byte ptr [edx + esi*1]
mov byte ptr [eax - 2], dl
mov dl, byte ptr [ecx - 1]
mov byte ptr [eax - 1], dl
jne short loc_8026a1
loc_8026d0:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
