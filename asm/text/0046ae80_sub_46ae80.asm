.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_46ae80
public loc_46aeb8
public loc_46aecc
public loc_46aee3
.text segment byte public use32 'CODE'
sub_46ae80:
mov eax, dword ptr [ecx]
cmp eax, 8
jge short loc_46aee3
lea eax, [eax + eax*2 + 051h]
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [ecx]
lea edx, [eax + eax*4]
push edi
lea edi, [ecx + edx*8 + 4]
mov esi, edi
mov eax, ebx
sub esi, ebx
loc_46aeb8:
mov dl, byte ptr [eax]
mov byte ptr [eax + esi*1], dl
inc eax
test dl, dl
jne short loc_46aeb8
lea eax, [ebx + 018h]
lea esi, [edi + 018h]
sub esi, eax
lea ebx, [ebx]
loc_46aecc:
mov dl, byte ptr [eax]
mov byte ptr [eax + esi*1], dl
inc eax
test dl, dl
jne short loc_46aecc
mov eax, dword ptr [ecx]
pop edi
inc eax
pop esi
mov dword ptr [ecx], eax
mov al, 1
pop ebx
ret 8
loc_46aee3:
xor al, al
ret 8
db 0FFh,0EBh,093h,089h,090h,090h,090h,090h
.text ends
end
