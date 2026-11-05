.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6560e0:near
public sub_657af0
public loc_657b1a
public loc_657b28
public loc_657b2f
.text segment byte public use32 'CODE'
sub_657af0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 01F6h
jg short loc_657b2f
je short loc_657b1a
sub eax, 0C8h
je short loc_657b1a
sub eax, 8
je short loc_657b1a
sub eax, 0CEh
jne short loc_657b28
loc_657b1a:
push 0516h
mov ecx, esi
call near ptr sub_6560e0
mov edi, eax
loc_657b28:
mov eax, edi
pop edi
pop esi
ret 4
loc_657b2f:
sub eax, 01FAh
je short loc_657b1a
dec eax
jne short loc_657b28
mov ecx, dword ptr [esi + 8]
mov al, byte ptr [ecx + 010h]
test al, al
jne short loc_657b28
push 0D0h
mov ecx, esi
call near ptr sub_6560e0
mov edi, eax
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
