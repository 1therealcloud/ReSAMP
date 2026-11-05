.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z14RwMatrixCreatev:near
extern _Z8_rwerroriz:near
public sub_7ebd50
public loc_7ebd9b
public loc_7ebdae
public loc_7ebdb6
public loc_7ebdc9
.text segment byte public use32 'CODE'
sub_7ebd50:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
push esi
push 030183h
push 020h
call dword ptr [eax + 0134h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7ebd9b
push 020h
push 080000013h
mov dword ptr [esp + 0Ch], 0183h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_7ebd9b:
mov eax, dword ptr [esp + 010h]
test al, 1
mov dword ptr [esi], eax
je short loc_7ebdae
mov dword ptr [esi + 4], 0
jmp short loc_7ebdb6
loc_7ebdae:
call near ptr _Z14RwMatrixCreatev
mov dword ptr [esi + 4], eax
loc_7ebdb6:
test byte ptr [esi], 2
je short loc_7ebdc9
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
add esp, 8
ret
loc_7ebdc9:
call near ptr _Z14RwMatrixCreatev
mov dword ptr [esi + 8], eax
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
