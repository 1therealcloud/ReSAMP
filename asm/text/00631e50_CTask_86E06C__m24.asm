.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleHitByGunFromRear__ctor:near
extern CTaskSimpleHitByGunFromRight__ctor:near
extern CTask_86DC4C__constructor:near
extern CTask_86DC88__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_631e50:near
public CTask_86E06C__m24
public loc_631e7b
public loc_631eb1
public loc_631ee3
public loc_631f15
public loc_631f47
public def_631E74
public jpt_631E74
.text segment byte public use32 'CODE'
CTask_86E06C__m24:
push -1
push offset _eh_handler_631e50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov ecx, dword ptr [ecx + 0Ch]
xor eax, eax
cmp ecx, 3
db 0Fh,087h,0D5h,00h,00h,00h ; ja 0x631f49
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x631f5c]
dd offset jpt_631E74
loc_631e7b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_631f47
mov ecx, eax
call near ptr CTask_86DC88__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_631eb1:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_631f47
mov ecx, eax
call near ptr CTaskSimpleHitByGunFromRight__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_631ee3:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_631f47
mov ecx, eax
call near ptr CTaskSimpleHitByGunFromRear__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_631f15:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je short loc_631f47
mov ecx, eax
call near ptr CTask_86DC4C__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_631f47:
xor eax, eax
def_631E74:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
mov edi, edi
jpt_631E74:
dd offset loc_631ee3
dd offset loc_631e7b
dd offset loc_631f15
dd offset loc_631eb1
nop
nop
nop
nop
.text ends
end
