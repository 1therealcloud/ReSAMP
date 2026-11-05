.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern unk_858628:byte
public sub_6f6320
public loc_6f6333
public loc_6f6367
.text segment byte public use32 'CODE'
sub_6f6320:
mov eax, dword ptr [ecx + 014h]
sub esp, 030h
test eax, eax
lea edx, [eax + 030h]
jne short loc_6f6367
lea edx, [ecx + 4]
lea eax, [ecx + 4]
loc_6f6333:
fld dword ptr [edx + 8]
push 0
fadd dword ptr ds:[unk_858628]
push 0
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 01Ch]
push ecx
lea ecx, [esp + 024h]
push ecx
push ecx
fstp dword ptr [esp]
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
test al, al
setne al
add esp, 05Ch
ret
loc_6f6367:
add eax, 030h
jmp short loc_6f6333
db 090h,090h,090h,090h
.text ends
end
