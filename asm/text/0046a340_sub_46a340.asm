.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_46a340
public loc_46a34f
public loc_46a362
.text segment byte public use32 'CODE'
sub_46a340:
mov edx, dword ptr [esp + 4]
push ebx
push esi
mov eax, ecx
mov esi, eax
sub esi, edx
lea esp, [esp]
loc_46a34f:
mov bl, byte ptr [edx]
mov byte ptr [edx + esi*1], bl
inc edx
test bl, bl
jne short loc_46a34f
mov edx, dword ptr [esp + 010h]
lea esi, [eax + 018h]
sub esi, edx
loc_46a362:
mov bl, byte ptr [edx]
mov byte ptr [edx + esi*1], bl
inc edx
test bl, bl
jne short loc_46a362
pop esi
pop ebx
ret 8
xor dl, byte ptr [eax - 06F6F6F70h]
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
