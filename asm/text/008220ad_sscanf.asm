.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strlen:near
extern sub_8290d4:near
public sscanf
.text segment byte public use32 'CODE'
sscanf:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 8]
push eax
mov dword ptr [ebp - 014h], 049h
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 020h], eax
call near ptr _strlen
mov dword ptr [ebp - 01Ch], eax
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 020h]
push eax
call near ptr sub_8290d4
add esp, 010h
leave
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
