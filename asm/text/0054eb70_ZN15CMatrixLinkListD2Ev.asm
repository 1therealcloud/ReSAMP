.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_54eb70:near
public _ZN15CMatrixLinkListD2Ev
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkListD2Ev:
push -1
push offset _eh_handler_54eb70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 01A4h]
mov dword ptr [esp + 010h], 4
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0150h]
mov byte ptr [esp + 010h], 3
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0FCh]
mov byte ptr [esp + 010h], 2
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 0A8h]
mov byte ptr [esp + 010h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esi + 054h]
mov byte ptr [esp + 010h], 0
call near ptr _ZN7CMatrixD2Ev
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
