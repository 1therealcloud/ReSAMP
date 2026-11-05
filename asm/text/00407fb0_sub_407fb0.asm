.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4c00:byte
extern unk_8e4cd0:byte
public sub_407fb0
public loc_407fc0
public loc_407fcf
public loc_407fe7
public loc_407ff2
.text segment byte public use32 'CODE'
sub_407fb0:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
push esi
jmp short loc_407fc0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_407fc0:
lea eax, [ecx + edx*1]
and eax, 080000007h
jns short loc_407fcf
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_407fcf:
mov eax, dword ptr [eax*4 + unk_8e4c00]
test eax, eax
jl short loc_407fe7
lea esi, [eax + eax*4]
cmp byte ptr [esi*4 + unk_8e4cd0], 1
je short loc_407ff2
loc_407fe7:
inc ecx
cmp ecx, 8
jl short loc_407fc0
mov eax, 7
loc_407ff2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
