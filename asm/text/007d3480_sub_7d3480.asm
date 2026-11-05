.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d3480
public loc_7d3492
public loc_7d34a9
public loc_7d34b9
public loc_7d34be
.text segment byte public use32 'CODE'
sub_7d3480:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
push edi
test ecx, ecx
jne short loc_7d3492
test edx, edx
je short loc_7d34b9
loc_7d3492:
mov eax, dword ptr [ecx + 01D0h]
test eax, eax
jle short loc_7d34b9
mov ecx, dword ptr [ecx + 01D4h]
lea esi, [eax + eax*4]
lea ecx, [esi + ecx*1 - 5]
loc_7d34a9:
mov esi, dword ptr [edx]
mov edi, dword ptr [ecx]
cmp esi, edi
je short loc_7d34be
dec eax
sub ecx, 5
test eax, eax
jne short loc_7d34a9
loc_7d34b9:
pop edi
xor eax, eax
pop esi
ret
loc_7d34be:
xor eax, eax
pop edi
mov al, byte ptr [ecx + 4]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
