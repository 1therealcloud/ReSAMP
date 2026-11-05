.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory8FindItemEjRjS0_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RequestFileEiiiii:near
extern _ZN7CKeyGen17AppendStringToKeyEjPKc:near
extern _ZN8CClothes17ms_clothesImageIdE:byte
extern _playerImg:byte
extern a_dff:byte
public _ZN15CClothesBuilder15RequestGeometryEij
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder15RequestGeometryEij:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
or byte ptr [eax + 013h], 2
mov eax, dword ptr [esp + 010h]
push offset a_dff
push eax
call near ptr _ZN7CKeyGen17AppendStringToKeyEjPKc
add esp, 8
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 8]
push edx
push eax
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory8FindItemEjRjS0_
mov eax, dword ptr ds:[_ZN8CClothes17ms_clothesImageIdE]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push 012h
push eax
push ecx
push edx
push esi
call near ptr _ZN10CStreaming11RequestFileEiiiii
add esp, 014h
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
