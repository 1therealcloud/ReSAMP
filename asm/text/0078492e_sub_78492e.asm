.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87b0d0:byte
public sub_78492e
public loc_784946
public loc_784953
public loc_784959
public loc_784965
.text segment byte public use32 'CODE'
sub_78492e:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 03Ch]
test ecx, ecx
push edi
mov dword ptr [esi], offset unk_87b0d0
je short loc_784946
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_784946:
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
je short loc_784953
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_784953:
push 4
lea edi, [esi + 044h]
pop ebx
loc_784959:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_784965
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_784965:
add edi, 4
dec ebx
jne short loc_784959
pop edi
mov ecx, esi
pop esi
pop ebx
jmp near ptr sub_781ed0
.text ends
end
