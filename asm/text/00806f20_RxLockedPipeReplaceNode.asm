.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PipelineNodeDestroy:near
extern __NodeCreate:near
public _RxLockedPipeReplaceNode
public loc_806f85
public loc_806f98
public loc_806fbb
public loc_806ff3
public loc_806ffb
public loc_807009
public loc_807013
public loc_807022
public loc_807033
.text segment byte public use32 'CODE'
_RxLockedPipeReplaceNode:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
test ebp, ebp
je near ptr loc_807033
cmp dword ptr [ebp], 0
je near ptr loc_807033
mov esi, dword ptr [esp + 014h]
test esi, esi
je near ptr loc_807033
cmp dword ptr [esi], 0
je near ptr loc_807033
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je near ptr loc_807033
mov eax, dword ptr [ebp + 4]
mov edx, dword ptr [ebp + 8]
push ecx
lea eax, [eax + eax*4]
lea ebx, [edx + eax*8]
push ebx
push ebp
call near ptr __NodeCreate
add esp, 0Ch
test eax, eax
je near ptr loc_807033
mov eax, dword ptr [ebx + 4]
mov edx, dword ptr [esi + 4]
cmp eax, edx
jae short loc_806f85
mov edx, eax
loc_806f85:
test edx, edx
push edi
jbe short loc_806f98
mov esi, dword ptr [esi + 8]
mov edi, dword ptr [ebx + 8]
mov ecx, edx
rep movsd
mov esi, dword ptr [esp + 018h]
loc_806f98:
mov ecx, dword ptr [ebx + 4]
cmp edx, ecx
jae short loc_806fbb
mov edi, dword ptr [esi + 8]
sub ecx, edx
shl ecx, 2
lea edi, [edi + edx*4]
mov edx, ecx
or eax, 0FFFFFFFFh
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_806fbb:
mov ecx, dword ptr [ebp + 8]
mov eax, 066666667h
sub ebx, ecx
xor edi, edi
imul ebx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 066666667h
mov ebx, edx
mov edx, esi
sub edx, ecx
imul edx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ebp + 4]
test eax, eax
jbe short loc_807022
xor esi, esi
loc_806ff3:
xor eax, eax
cmp dword ptr [esi + ecx*1 + 4], eax
jbe short loc_807013
loc_806ffb:
mov ecx, dword ptr [esi + ecx*1 + 8]
cmp dword ptr [ecx + eax*4], edx
lea ecx, [ecx + eax*4]
jne short loc_807009
mov dword ptr [ecx], ebx
loc_807009:
mov ecx, dword ptr [ebp + 8]
inc eax
cmp eax, dword ptr [esi + ecx*1 + 4]
jb short loc_806ffb
loc_807013:
mov eax, dword ptr [ebp + 4]
inc edi
add esi, 028h
cmp edi, eax
jb short loc_806ff3
mov esi, dword ptr [esp + 018h]
loc_807022:
push ebp
push esi
call near ptr _PipelineNodeDestroy
add esp, 8
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
ret
loc_807033:
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
