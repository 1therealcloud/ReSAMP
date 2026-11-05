.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ov_time_seek:near
extern unk_858c54:byte
extern unk_858cdc:byte
public _CAudioFileVorbis__seek
public loc_502689
public loc_5026a1
.text segment byte public use32 'CODE'
_CAudioFileVorbis__seek:
mov al, byte ptr [ecx + 01Ch]
test al, al
je short loc_5026a1
mov eax, dword ptr [esp + 4]
fild dword ptr [esp + 4]
test eax, eax
jge short loc_502689
fadd dword ptr ds:[unk_858c54]
loc_502689:
fmul dword ptr ds:[unk_858cdc]
mov ecx, dword ptr [ecx + 018h]
sub esp, 8
fstp qword ptr [esp]
push ecx
call near ptr ov_time_seek
add esp, 0Ch
loc_5026a1:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
