.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c980f8:byte
extern unk_c980fc:byte
extern unk_c98b40:byte
extern unk_c98e88:byte
extern unk_c991d0:byte
extern unk_c991d4:byte
extern unk_c99860:byte
extern unk_c99c80:byte
extern unk_c99c84:byte
extern unk_c9a5ec:byte
extern unk_c9a5f0:byte
public __rwD3D9RenderStateFlushCache
public loc_7fc210
public loc_7fc248
public loc_7fc258
public loc_7fc263
public loc_7fc2ae
public loc_7fc2bf
.text segment byte public use32 'CODE'
__rwD3D9RenderStateFlushCache:
mov eax, dword ptr ds:[unk_c9a5ec]
push ebx
xor ebx, ebx
push esi
cmp eax, ebx
push edi
je short loc_7fc258
xor esi, esi
loc_7fc210:
mov eax, dword ptr [esi*4 + unk_c98b40]
mov ecx, dword ptr [eax*8 + unk_c991d0]
mov edx, dword ptr [eax*4 + unk_c98e88]
cmp edx, ecx
mov dword ptr [eax*8 + unk_c991d4], ebx
je short loc_7fc248
mov edx, dword ptr ds:[__RwD3DDevice]
mov dword ptr [eax*4 + unk_c98e88], ecx
push ecx
push eax
mov edi, dword ptr [edx]
push edx
call dword ptr [edi + 0E4h]
loc_7fc248:
mov eax, dword ptr ds:[unk_c9a5ec]
inc esi
cmp esi, eax
jb short loc_7fc210
mov dword ptr ds:[unk_c9a5ec], ebx
loc_7fc258:
cmp dword ptr ds:[unk_c9a5f0], ebx
je short loc_7fc2bf
xor edi, edi
push ebp
loc_7fc263:
mov ecx, dword ptr [edi*8 + unk_c99c80]
mov esi, dword ptr [edi*8 + unk_c99c84]
mov eax, ecx
mov edx, esi
shl eax, 5
add edx, eax
lea eax, [ecx + edx*1]
mov edx, dword ptr [eax*8 + unk_c980f8]
mov ebp, dword ptr [eax*4 + unk_c99860]
cmp ebp, edx
mov dword ptr [eax*8 + unk_c980fc], ebx
je short loc_7fc2ae
mov dword ptr [eax*4 + unk_c99860], edx
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push esi
mov ebp, dword ptr [eax]
push ecx
push eax
call dword ptr [ebp + 010Ch]
loc_7fc2ae:
mov eax, dword ptr ds:[unk_c9a5f0]
inc edi
cmp edi, eax
jb short loc_7fc263
mov dword ptr ds:[unk_c9a5f0], ebx
pop ebp
loc_7fc2bf:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
