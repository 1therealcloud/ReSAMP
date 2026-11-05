.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming24GetDefaultCabDriverModelEv:near
public _ZN11CPopulation30LoadSpecificDriverModelsForCarEi
public loc_611810
public loc_61181d
public loc_61182d
public loc_61183e
public loc_61185a
public loc_61186a
public loc_61187a
public loc_611886
public loc_611888
public loc_6118a8
.text segment byte public use32 'CODE'
_ZN11CPopulation30LoadSpecificDriverModelsForCarEi:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFE67h
cmp eax, 048h
db 0Fh,087h,084h,00h,00h,00h ; ja 0x611886
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6118a8]
dd offset loc_6118a8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x611888]
dd offset loc_611888
loc_611810:
push 0Ah
push 017h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
ret
loc_61181d:
push 0Ah
push 09Bh
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
ret
loc_61182d:
push 0Ah
call near ptr _ZN10CStreaming24GetDefaultCabDriverModelEv
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
ret
loc_61183e:
push 0Ah
push 0F7h
call near ptr _ZN10CStreaming12RequestModelEii
push 0Ah
push 0F8h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 010h
ret
loc_61185a:
push 0Ah
push 0FFh
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
ret
loc_61186a:
push 0Ah
push 0108h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
ret
loc_61187a:
push 0Ah
push 047h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_611886:
ret
nop
loc_611888:
dd offset loc_61185a
dd offset loc_61182d
dd offset loc_61186a
dd offset loc_61187a
dd offset loc_61181d
dd offset loc_61183e
dd offset loc_611810
dd offset loc_611886
loc_6118a8:
db 00h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h,02h,07h
db 07h,07h,07h,03h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,04h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,05h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,06h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
