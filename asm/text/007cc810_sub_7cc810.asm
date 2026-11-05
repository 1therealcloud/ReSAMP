.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpUVAnimLinearInterpolatorInfo:byte
extern __rpUVAnimParamInterpolatorInf:byte
extern sub_7cc760:near
extern sub_7ccc50:near
public sub_7cc810
public loc_7cc84b
public loc_7cc866
.text segment byte public use32 'CODE'
sub_7cc810:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 020h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [ebx]
mov ecx, dword ptr ds:[__rpUVAnimLinearInterpolatorInfo]
mov eax, dword ptr [edx]
cmp eax, ecx
jne short loc_7cc84b
lea ecx, [esi + 8]
push edi
push ecx
call near ptr sub_7ccc50
add esp, 8
test eax, eax
jne short loc_7cc866
loc_7cc84b:
mov edx, dword ptr [ebx]
mov ecx, dword ptr ds:[__rpUVAnimParamInterpolatorInf]
mov eax, dword ptr [edx]
cmp eax, ecx
jne short loc_7cc866
add esi, 8
push edi
push esi
call near ptr sub_7cc760
add esp, 8
loc_7cc866:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
