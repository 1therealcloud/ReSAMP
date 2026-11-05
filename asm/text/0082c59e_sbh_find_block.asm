.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
public ___sbh_find_block
public loc_82c5b0
public loc_82c5c2
public loc_82c5c8
.text segment byte public use32 'CODE'
___sbh_find_block:
mov eax, dword ptr ds:[unk_c9c2dc]
lea ecx, [eax + eax*4]
mov eax, dword ptr ds:[unk_c9c2e0]
lea ecx, [eax + ecx*4]
jmp short loc_82c5c2
loc_82c5b0:
mov edx, dword ptr [esp + 4]
sub edx, dword ptr [eax + 0Ch]
cmp edx, 0100000h
jb short loc_82c5c8
add eax, 014h
loc_82c5c2:
cmp eax, ecx
jb short loc_82c5b0
xor eax, eax
loc_82c5c8:
ret
.text ends
end
