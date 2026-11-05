.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z12FrontendIdlev:near
extern _Z12Initialise3DPv:near
extern _Z12PluginAttachv:near
extern _Z12RsInitializev:near
extern _Z18AttachInputDevicesv:near
extern _Z4IdlePv:near
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZN5CGame13FinalShutdownEv:near
extern _ZN5CGame18ShutdownRenderWareEv:near
extern _ZN5CGame22InitialiseOnceBeforeRWEv:near
extern unk_8631d4:byte
public _Z15AppEventHandler7RsEventPv
public @@psINITIALIZE
public @@psCAMERASIZE
public @@psACTIVATE
public @@psRWINITIALIZE
public @@psRWTERMINATE
public @@psTERMINATE
public @@psPLUGINATTACH
public @@psINPUTDEVICEATTACH
public @@psIDLE
public @@psRENDER
public loc_53ecd6
public loc_53ecdc
public psEvent_xlat_table
.text segment byte public use32 'CODE'
_Z15AppEventHandler7RsEventPv:
mov eax, dword ptr [esp + 4]
cmp eax, 026h
db 0Fh,087h,0B9h,00h,00h,00h ; ja 0x53ecd6
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x53ed08]
dd offset psEvent_xlat_table
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53ecdc]
dd offset loc_53ecdc
@@psINITIALIZE:
call near ptr _ZN5CGame22InitialiseOnceBeforeRWEv
call near ptr _Z12RsInitializev
neg eax
sbb eax, eax
neg eax
ret
@@psCAMERASIZE:
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
mov edx, dword ptr ds:[Camera]
fmul dword ptr ds:[unk_8631d4]
push 03FAAAAABh
push ecx
mov ecx, dword ptr [esp + 010h]
fptan
fstp st(0)
fstp dword ptr [esp]
push ecx
push edx
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
add esp, 010h
@@psACTIVATE:
mov eax, 1
ret
@@psRWINITIALIZE:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _Z12Initialise3DPv
add esp, 4
neg eax
sbb eax, eax
neg eax
ret
@@psRWTERMINATE:
mov ecx, dword ptr [esp + 8]
push ecx
call near ptr _ZN5CGame18ShutdownRenderWareEv
add esp, 4
mov eax, 1
ret
@@psTERMINATE:
call near ptr _ZN5CGame13FinalShutdownEv
mov eax, 1
ret
@@psPLUGINATTACH:
call near ptr _Z12PluginAttachv
neg eax
sbb eax, eax
neg eax
ret
@@psINPUTDEVICEATTACH:
call near ptr _Z18AttachInputDevicesv
mov eax, 1
ret
@@psIDLE:
mov edx, dword ptr [esp + 8]
push edx
call near ptr _Z4IdlePv
add esp, 4
mov eax, 1
ret
@@psRENDER:
call near ptr _Z12FrontendIdlev
mov eax, 1
ret
loc_53ecd6:
mov eax, 2
ret
loc_53ecdc:
dd offset @@psCAMERASIZE
dd offset @@psINPUTDEVICEATTACH
dd offset @@psPLUGINATTACH
dd offset @@psRWINITIALIZE
dd offset @@psRWTERMINATE
dd offset @@psINITIALIZE
dd offset @@psTERMINATE
dd offset @@psIDLE
dd offset @@psRENDER
dd offset @@psACTIVATE
dd offset loc_53ecd6
psEvent_xlat_table:
db 00h,0Ah,0Ah,0Ah,01h,0Ah,0Ah,0Ah,0Ah,02h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,03h,04h,0Ah,05h,06h,07h,08h,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,09h,090h
.text ends
end
