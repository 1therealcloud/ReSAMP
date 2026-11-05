.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _x_ismbbtype:near
extern unk_c9c1a4:byte
public __ismbbkana
public loc_83537b
.text segment byte public use32 'CODE'
__ismbbkana:
cmp dword ptr ds:[unk_c9c1a4], 03A4h
jne short loc_83537b
push 3
push 0
push dword ptr [esp + 0Ch]
call near ptr _x_ismbbtype
add esp, 0Ch
test eax, eax
je short loc_83537b
xor eax, eax
inc eax
ret
loc_83537b:
xor eax, eax
ret
.text ends
end
