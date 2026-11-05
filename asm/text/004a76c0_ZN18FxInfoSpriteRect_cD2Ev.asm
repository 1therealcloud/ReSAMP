.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17FxInterpInfo255_cD2Ev:near
extern _ZTV8FxInfo_c:byte
extern _eh_handler_4a76c0:near
public _ZN18FxInfoSpriteRect_cD2Ev
.text segment byte public use32 'CODE'
_ZN18FxInfoSpriteRect_cD2Ev:
push -1
push offset _eh_handler_4a76c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
call near ptr _ZN17FxInterpInfo255_cD2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV8FxInfo_c
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
