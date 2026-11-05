.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17ProcSurfaceInfo_cC2Ev:near
extern _ZN17ProcSurfaceInfo_cD2Ev:near
extern _ZN6List_cC2Ev:near
extern __vector_constructor:near
extern _eh_handler_5a3e20:near
extern destructor:near
extern sub_5a3070:near
public _ZN15ProcObjectMan_cC2Ev
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_cC2Ev:
push -1
push offset _eh_handler_5a3e20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push offset _ZN17ProcSurfaceInfo_cD2Ev
push offset _ZN17ProcSurfaceInfo_cC2Ev
mov esi, ecx
push 080h
push 048h
lea eax, [esi + 8]
push eax
mov dword ptr [esp + 018h], esi
call near ptr __vector_constructor
push offset destructor
push offset sub_5a3070
push 0200h
push 014h
lea ecx, [esi + 02408h]
push ecx
mov dword ptr [esp + 024h], 0
call near ptr __vector_constructor
lea ecx, [esi + 04C08h]
mov byte ptr [esp + 010h], 1
call near ptr _ZN6List_cC2Ev
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
