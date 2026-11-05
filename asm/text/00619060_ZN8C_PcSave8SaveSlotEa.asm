.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _InitUserDirectories:near
extern _ZN19CGenericGameStorage11GenericSaveEi:near
extern _ZN19CGenericGameStorage17MakeValidSaveNameEi:near
extern _ZN19CGenericGameStorage29DoGameSpecificStuffBeforeSaveEv:near
public _ZN8C_PcSave8SaveSlotEa
.text segment byte public use32 'CODE'
_ZN8C_PcSave8SaveSlotEa:
movsx eax, byte ptr [esp + 4]
push eax
call near ptr _ZN19CGenericGameStorage17MakeValidSaveNameEi
mov dword ptr ds:[PcSaveHelper], 0
call near ptr _InitUserDirectories
call near ptr _ZN19CGenericGameStorage29DoGameSpecificStuffBeforeSaveEv
push 0
call near ptr _ZN19CGenericGameStorage11GenericSaveEi
add esp, 8
test al, al
setne al
dec al
and eax, 2
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
