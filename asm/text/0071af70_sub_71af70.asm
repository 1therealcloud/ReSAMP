.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern sub_506ee0:near
extern unk_858b40:byte
public sub_71af70
public loc_71afa1
public loc_71afa4
public loc_71afb8
.text segment byte public use32 'CODE'
sub_71af70:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 01Ch], 1
je short loc_71afb8
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_71afb8
test byte ptr [esi + 0140h], 010h
jne short loc_71afb8
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_71afa1
add eax, 030h
jmp short loc_71afa4
loc_71afa1:
lea eax, [esi + 4]
loc_71afa4:
push eax
push 07Bh
mov ecx, offset AudioEngine
call near ptr sub_506ee0
or dword ptr [esi + 0140h], 010h
loc_71afb8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
