.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEStreamTransformer:byte
extern _ZN20CAEStreamTransformer15TransformBufferEPvmm:near
extern __imp__GetLastError@0:byte
extern __imp__ReadFile@20:byte
public _ZN13CAEDataStream10FillBufferEPvj
public loc_4dc1d9
public loc_4dc1fa
public loc_4dc215
.text segment byte public use32 'CODE'
_ZN13CAEDataStream10FillBufferEPvj:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [esi + 010h]
sub eax, ecx
mov ecx, dword ptr [esp + 0Ch]
push edi
sub eax, dword ptr [esi + 014h]
cmp ecx, eax
jae short loc_4dc1d9
mov eax, ecx
loc_4dc1d9:
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi + 4]
push 0
lea ecx, [esp + 014h]
push ecx
push eax
push edi
push edx
call dword ptr ds:[__imp__ReadFile@20]
test eax, eax
jne short loc_4dc1fa
call dword ptr ds:[__imp__GetLastError@0]
loc_4dc1fa:
mov al, byte ptr [esi + 020h]
test al, al
je short loc_4dc215
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
push edi
mov ecx, offset AEStreamTransformer
call near ptr _ZN20CAEStreamTransformer15TransformBufferEPvmm
loc_4dc215:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esp + 010h]
add ecx, eax
pop edi
mov dword ptr [esi + 010h], ecx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
