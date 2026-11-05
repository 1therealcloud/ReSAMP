.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _DefaultVideoMode:byte
extern _Z12RsInitializev:near
extern _Z13RsRwTerminatev:near
extern _Z14RsRwInitializePv:near
extern _Z14psSelectDevicev:near
extern _Z15AppEventHandler7RsEventPv:near
extern _psTerminate:near
extern aVms:byte
extern unk_c17050:byte
public _Z14RsEventHandler7RsEventPv
public loc_619b83
public @@rsSELECTDEVICE
public @@rsCOMMANDLINE
public @@rsINITDEBUG
public @@rsPREINITCOMMANDLINE
public loc_619bee
public @@rsRWTERMINATE
public @@rsRWINITIALIZE
public @@rsTERMINATE
public @@rsINITIALIZE
public loc_619c36
public loc_619c3b
public loc_619c40
public rsEventHandler_xlat_table
.text segment byte public use32 'CODE'
_Z14RsEventHandler7RsEventPv:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push esi
push edi
call near ptr _Z15AppEventHandler7RsEventPv
add esp, 8
cmp edi, 01Eh
jne short loc_619b83
mov dword ptr ds:[unk_c17050], 1
loc_619b83:
cmp eax, 2
db 0Fh,085h,0AFh,00h,00h,00h ; jne 0x619c3b
lea eax, [edi - 1]
cmp eax, 024h
db 0Fh,087h,09Eh,00h,00h,00h ; ja 0x619c36
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x619c64]
dd offset rsEventHandler_xlat_table
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x619c40]
dd offset loc_619c40
@@rsSELECTDEVICE:
call near ptr _Z14psSelectDevicev
neg eax
sbb eax, eax
pop edi
neg eax
pop esi
ret
@@rsCOMMANDLINE:
push esi
push 2
db 0E8h,0A4h,0FFh,0FFh,0FFh ; call 0x619b60
add esp, 8
@@rsINITDEBUG:
pop edi
mov eax, 1
pop esi
ret
@@rsPREINITCOMMANDLINE:
mov edi, offset aVms
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_619bee
mov eax, 1
xor ecx, ecx
test eax, eax
setne cl
pop edi
mov dword ptr ds:[_DefaultVideoMode], edx
pop esi
mov eax, ecx
ret
loc_619bee:
xor eax, eax
xor ecx, ecx
test eax, eax
setne cl
pop edi
pop esi
mov eax, ecx
ret
@@rsRWTERMINATE:
call near ptr _Z13RsRwTerminatev
pop edi
mov eax, 1
pop esi
ret
@@rsRWINITIALIZE:
push esi
call near ptr _Z14RsRwInitializePv
add esp, 4
neg eax
sbb eax, eax
pop edi
neg eax
pop esi
ret
@@rsTERMINATE:
call near ptr _psTerminate
pop edi
mov eax, 1
pop esi
ret
@@rsINITIALIZE:
call near ptr _Z12RsInitializev
neg eax
sbb eax, eax
pop edi
neg eax
pop esi
ret
loc_619c36:
mov eax, 2
loc_619c3b:
pop edi
pop esi
ret
mov edi, edi
loc_619c40:
dd offset @@rsCOMMANDLINE
dd offset @@rsINITDEBUG
dd offset @@rsRWINITIALIZE
dd offset @@rsRWTERMINATE
dd offset @@rsSELECTDEVICE
dd offset @@rsINITIALIZE
dd offset @@rsTERMINATE
dd offset @@rsPREINITCOMMANDLINE
dd offset loc_619c36
rsEventHandler_xlat_table:
db 00h,08h,01h,08h,08h,08h,08h,08h,08h,01h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,02h,03h,04h,05h,06h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,07h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
