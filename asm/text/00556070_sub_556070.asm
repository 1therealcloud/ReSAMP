.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_CRANE_HARNESS:byte
extern MI_CRANE_MAGNET:byte
extern MI_MINI_MAGNET:byte
extern MI_WRECKING_BALL:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _eh_handler_556070:near
public sub_556070
public loc_5560b7
public loc_5560c0
public loc_5560c9
public loc_5560d2
public loc_5560d9
public loc_556102
public loc_556104
public loc_556142
public loc_55614b
public def_5560B0
public jpt_5560B0
.text segment byte public use32 'CODE'
sub_556070:
push -1
push offset _eh_handler_556070
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0314h]
test eax, eax
lea esi, [edi + 0314h]
db 0Fh,085h,0E5h,00h,00h,00h ; jne 0x556183
movzx eax, byte ptr [edi + 0325h]
dec eax
cmp eax, 6
db 0Fh,087h,0D4h,00h,00h,00h ; ja 0x556183
push ebp
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x556194]
dd offset jpt_5560B0
loc_5560b7:
movzx ebp, word ptr ds:[MI_CRANE_MAGNET]
jmp short loc_5560d9
loc_5560c0:
movzx ebp, word ptr ds:[MI_CRANE_HARNESS]
jmp short loc_5560d9
loc_5560c9:
movzx ebp, word ptr ds:[MI_WRECKING_BALL]
jmp short loc_5560d9
loc_5560d2:
movzx ebp, word ptr ds:[MI_MINI_MAGNET]
loc_5560d9:
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_556102
push 1
push ebp
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
jmp short loc_556104
loc_556102:
xor eax, eax
loc_556104:
push esi
mov ecx, eax
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esi], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
fld dword ptr [edi + 017Ch]
mov eax, dword ptr [esi]
fld dword ptr [edi + 0178h]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [edi + 0174h]
test ecx, ecx
je short loc_556142
fstp dword ptr [ecx + 030h]
mov ecx, dword ptr [eax + 014h]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [eax + 014h]
fstp dword ptr [edx + 038h]
jmp short loc_55614b
loc_556142:
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
loc_55614b:
mov eax, dword ptr [esi]
mov byte ptr [eax + 013Ch], 5
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx]
push 0
call dword ptr [edx + 010h]
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 02000000h
mov eax, dword ptr [esi]
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
mov dword ptr [edi + 0318h], 0
mov byte ptr [edi + 0326h], 0
pop ebp
def_5560B0:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
jpt_5560B0:
dd offset loc_5560b7
dd offset loc_5560c0
dd offset loc_5560d2
dd offset loc_5560b7
dd offset loc_5560c9
dd offset loc_5560b7
dd offset loc_5560b7
.text ends
end
