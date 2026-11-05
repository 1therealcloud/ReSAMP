.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
public sub_536fe0
public loc_537000
public loc_537016
public loc_537019
public loc_537024
public loc_537040
public loc_537050
public loc_537052
.text segment byte public use32 'CODE'
sub_536fe0:
push esi
mov esi, dword ptr [esp + 0Ch]
cmp dword ptr [esi], 0
push edi
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr [edi]
mov ecx, offset PC_Scratch
jle short loc_537050
cmp byte ptr [edx], 0
je short loc_537050
jmp short loc_537000
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_537000:
mov al, byte ptr [edx]
cmp al, 0Ah
je short loc_537024
test al, al
je short loc_537024
cmp al, 020h
jb short loc_537016
cmp al, 02Ch
je short loc_537016
mov byte ptr [ecx], al
jmp short loc_537019
loc_537016:
mov byte ptr [ecx], 020h
loc_537019:
mov eax, dword ptr [esi]
inc ecx
inc edx
dec eax
test eax, eax
mov dword ptr [esi], eax
jg short loc_537000
loc_537024:
inc edx
mov dword ptr [edi], edx
mov byte ptr [ecx], 0
mov cl, byte ptr ds:[PC_Scratch]
cmp cl, 020h
mov eax, offset PC_Scratch
ja short loc_537052
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_537040:
test cl, cl
je short loc_537052
mov cl, byte ptr [eax + 1]
inc eax
cmp cl, 020h
jbe short loc_537040
pop edi
pop esi
ret
loc_537050:
xor eax, eax
loc_537052:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
