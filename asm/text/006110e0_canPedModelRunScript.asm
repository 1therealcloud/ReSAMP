.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern aBarguy:byte
extern aBrowse:byte
extern aCoplook:byte
extern aCopsit:byte
extern aDancer:byte
extern aPedcard:byte
extern aPedroul:byte
extern aPedslot:byte
extern aStripm:byte
extern aStripw:byte
extern strcasecmp:near
public canPedModelRunScript
public loc_6110ed
public loc_611174
public loc_61117a
public loc_6111f0
public loc_61121e
public loc_61123a
public loc_611240
public loc_61124c
public loc_611254
public loc_6112b0
public loc_6112b8
public loc_611364
public loc_61136c
.text segment byte public use32 'CODE'
canPedModelRunScript:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
jne short loc_6110ed
mov al, 1
pop esi
ret
loc_6110ed:
push ebx
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, dword ptr [eax + 028h]
push offset aCopsit
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 0Fh,084h,02Dh,01h,00h,00h ; je 0x611240
push offset aCoplook
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 0Fh,084h,017h,01h,00h,00h ; je 0x611240
push offset aBrowse
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 0Fh,084h,01h,01h,00h,00h ; je 0x611240
cmp ebx, 6
db 0Fh,084h,0F2h,00h,00h,00h ; je 0x61123a
push offset aDancer
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 075h,020h ; jne 0x61117a
lea eax, [edi - 0Ch]
cmp eax, 059h
db 0Fh,087h,0D4h,00h,00h,00h ; ja 0x61123a
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x611254]
dd offset loc_611254
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x61124c]
dd offset loc_61124c
loc_611174:
pop edi
pop ebx
mov al, 1
pop esi
ret
loc_61117a:
push offset aBarguy
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 0Fh,084h,08Eh,00h,00h,00h ; je 0x61121e
push offset aPedroul
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 074h,07Ch ; je 0x61121e
push offset aPedcard
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 074h,06Ah ; je 0x61121e
push offset aPedslot
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 074h,058h ; je 0x61121e
push offset aStripw
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 075h,018h ; jne 0x6111f0
lea eax, [edi - 057h]
cmp eax, 0AAh
db 077h,058h ; ja 0x61123a
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x6112b8]
dd offset loc_6112b8
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6112b0]
dd offset loc_6112b0
loc_6111f0:
push offset aStripm
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
db 0Fh,085h,06Eh,0FFh,0FFh,0FFh ; jne 0x611174
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 028h]
xor ecx, ecx
pop edi
cmp edx, 5
setne cl
pop ebx
mov al, cl
pop esi
ret
loc_61121e:
lea eax, [edi - 01Bh]
cmp eax, 0D4h
db 0Fh,087h,048h,0FFh,0FFh,0FFh ; ja 0x611174
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x61136c]
dd offset loc_61136c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x611364]
dd offset loc_611364
loc_61123a:
pop edi
pop ebx
xor al, al
pop esi
ret
loc_611240:
pop edi
cmp ebx, 6
pop ebx
sete al
pop esi
ret
mov edi, edi
loc_61124c:
dd offset loc_611174
dd offset loc_61123a
loc_611254:
db 00h,01h,01h,01h,01h,01h,01h,01h,00h,01h,00h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h
db 01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,00h,00h
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 01h,00h,01h,01h,01h,01h,00h,01h,01h,00h,08Bh,0FFh
loc_6112b0:
dd offset loc_611174
dd offset loc_61123a
loc_6112b8:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,090h
loc_611364:
dd offset loc_61123a
dd offset loc_611174
loc_61136c:
db 00h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,00h,00h,00h,01h
db 01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,00h,00h,01h
db 01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 01h,01h,01h,01h,01h,01h,00h,00h,01h,01h,00h,00h,01h,00h,00h,01h
db 01h,00h,01h,01h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
