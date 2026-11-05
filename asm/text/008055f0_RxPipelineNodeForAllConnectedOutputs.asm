.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeForAllConnectedOutputs
public loc_80562d
public loc_805651
public loc_805659
public loc_805660
.text segment byte public use32 'CODE'
_RxPipelineNodeForAllConnectedOutputs:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
push edi
je short loc_805660
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_805660
mov ecx, dword ptr [edi + 8]
cmp esi, ecx
jb short loc_805660
mov eax, dword ptr [edi + 4]
lea eax, [eax + eax*4]
lea ecx, [ecx + eax*8]
cmp esi, ecx
jae short loc_805660
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_805660
mov eax, dword ptr [esi + 4]
push ebx
xor ebx, ebx
push ebp
test eax, eax
jbe short loc_805659
mov ebp, dword ptr [esp + 020h]
loc_80562d:
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr [edx + ebx*4]
cmp eax, ecx
jae short loc_805651
mov ecx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
push ebp
lea edx, [ecx + eax*8]
push edx
push esi
call dword ptr [esp + 028h]
add esp, 0Ch
test eax, eax
je short loc_805659
loc_805651:
mov eax, dword ptr [esi + 4]
inc ebx
cmp ebx, eax
jb short loc_80562d
loc_805659:
pop ebp
pop ebx
mov eax, esi
pop edi
pop esi
ret
loc_805660:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
