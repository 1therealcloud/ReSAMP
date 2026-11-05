.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77f0bb
public loc_77f0c9
public loc_77f0e0
public loc_77f0e8
public loc_77f0ed
public loc_77f0f2
public loc_77f0f4
.text segment byte public use32 'CODE'
sub_77f0bb:
push esi
push edi
xor edi, edi
cmp edi, dword ptr [esp + 0Ch]
jae short loc_77f0e0
mov esi, ebx
sub esi, eax
loc_77f0c9:
mov cl, byte ptr [esi + eax*1]
mov dl, byte ptr [eax]
db 03Ah,0CAh ; cmp cl, dl
jl short loc_77f0ed
jg short loc_77f0e8
inc edi
inc eax
cmp edi, dword ptr [esp + 0Ch]
jb short loc_77f0c9
cmp edi, dword ptr [esp + 0Ch]
loc_77f0e0:
jne short loc_77f0f2
cmp byte ptr [edi + ebx*1], 0
je short loc_77f0f2
loc_77f0e8:
xor eax, eax
inc eax
jmp short loc_77f0f4
loc_77f0ed:
or eax, 0FFFFFFFFh
jmp short loc_77f0f4
loc_77f0f2:
xor eax, eax
loc_77f0f4:
pop edi
pop esi
ret 4
.text ends
end
