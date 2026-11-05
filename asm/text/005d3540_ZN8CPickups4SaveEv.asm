.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups18DisplayHelpMessageE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern _ZN8CPickups8aPickUpsE:byte
extern unk_97d640:byte
public _ZN8CPickups4SaveEv
public loc_5d3547
public loc_5d3582
.text segment byte public use32 'CODE'
_ZN8CPickups4SaveEv:
push esi
push edi
mov esi, offset _ZN8CPickups8aPickUpsE
loc_5d3547:
push 020h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esi, 020h
add esp, 8
cmp esi, offset unk_97d640
jl short loc_5d3547
push 2
push offset _ZN8CPickups20CollectedPickUpIndexE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CPickups18DisplayHelpMessageE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
mov esi, offset _ZN8CPickups17aPickUpsCollectedE
mov edi, 014h
loc_5d3582:
push 4
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 4
dec edi
jne short loc_5d3582
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
