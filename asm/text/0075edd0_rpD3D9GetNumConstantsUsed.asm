.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c94af8:byte
public __rpD3D9GetNumConstantsUsed
public loc_75edea
public loc_75ee09
public loc_75ee26
public loc_75ee2e
public loc_75ee36
public loc_75ee49
public loc_75ee51
.text segment byte public use32 'CODE'
__rpD3D9GetNumConstantsUsed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, 5
mov al, byte ptr [edi]
test al, 0Fh
je short loc_75edea
mov cl, al
and ecx, 0Fh
lea ecx, [ecx + ecx*1 + 5]
loc_75edea:
test al, 0F0h
je short loc_75ee09
and eax, 0FFh
mov esi, eax
shr esi, 4
lea eax, [esi + 3]
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
lea ecx, [eax + esi*2]
loc_75ee09:
mov al, byte ptr [edi + 1]
test al, 0Fh
je short loc_75ee26
mov esi, eax
and esi, 0Fh
lea eax, [esi + 3]
cdq
and edx, 3
add eax, edx
sar eax, 2
add eax, ecx
lea ecx, [eax + esi*4]
loc_75ee26:
mov dl, byte ptr [edi + 2]
test dl, dl
jns short loc_75ee2e
inc ecx
loc_75ee2e:
mov al, byte ptr [edi + 3]
test al, 3
jbe short loc_75ee36
inc ecx
loc_75ee36:
test al, 0FCh
je short loc_75ee49
and eax, 0FFh
shr eax, 2
add ecx, dword ptr [eax*4 + unk_c94af8]
loc_75ee49:
pop edi
pop esi
test dl, 1
je short loc_75ee51
inc ecx
loc_75ee51:
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
