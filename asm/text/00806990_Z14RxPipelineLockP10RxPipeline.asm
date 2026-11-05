.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LockPipelineExpandData:near
extern _ReallocAndFixupSuperBlock:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public _Z14RxPipelineLockP10RxPipeline
public loc_8069dc
public loc_8069f1
public loc_806a34
public loc_806a3a
public loc_806a53
public loc_806a6c
public loc_806a93
public loc_806aaa
.text segment byte public use32 'CODE'
_Z14RxPipelineLockP10RxPipeline:
sub esp, 8
push ebp
push esi
mov esi, dword ptr [esp + 014h]
push edi
cmp dword ptr [esi], 0
jne near ptr loc_806aaa
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [eax + ecx*1 + 038h]
lea eax, [eax + eax*4]
lea edi, [eax + eax*8]
mov eax, dword ptr [esi + 8]
shl edi, 2
test eax, eax
je short loc_8069f1
cmp edi, dword ptr [esi + 024h]
jbe short loc_8069dc
push edi
push esi
call near ptr _ReallocAndFixupSuperBlock
add esp, 8
test eax, eax
jne short loc_8069dc
pop edi
pop esi
pop ebp
add esp, 8
ret
loc_8069dc:
push esi
push esi
call near ptr _LockPipelineExpandData
add esp, 8
test eax, eax
jne short loc_806a3a
pop edi
pop esi
pop ebp
add esp, 8
ret
loc_8069f1:
push 01030409h
push edi
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [esi + 020h], eax
test eax, eax
jne short loc_806a34
push edi
push 080000013h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
add esp, 8
ret
loc_806a34:
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 8], eax
loc_806a3a:
mov eax, dword ptr [esi + 8]
mov dword ptr [esi], 1
test eax, eax
je short loc_806aaa
mov eax, dword ptr [esi + 4]
xor ebp, ebp
test eax, eax
jbe short loc_806aaa
push ebx
xor ebx, ebx
loc_806a53:
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [ebx + edx*1]
lea eax, [ebx + edx*1]
add edi, 4
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_806a6c
push eax
call ecx
add esp, 4
loc_806a6c:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [ebx + eax*1]
mov edx, dword ptr [eax + 03Ch]
dec edx
mov dword ptr [eax + 03Ch], edx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + ecx*1]
mov ecx, dword ptr [eax + 03Ch]
test ecx, ecx
jne short loc_806a93
mov edi, dword ptr [edi + 8]
test edi, edi
je short loc_806a93
push eax
call edi
add esp, 4
loc_806a93:
mov edx, dword ptr [esi + 8]
inc ebp
mov dword ptr [ebx + edx*1 + 0Ch], 0
mov eax, dword ptr [esi + 4]
add ebx, 028h
cmp ebp, eax
jb short loc_806a53
pop ebx
loc_806aaa:
mov eax, esi
pop edi
pop esi
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
