.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN4CPeddlEPv:near
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_461170:byte
public _eh_unwind_461170_0
public _eh_unwind_461170_2
public _eh_unwind_461170_1
public _eh_unwind_461170_3
public _eh_unwind_461170_4
public _eh_unwind_461170_5
public _eh_unwind_461170_6
public _eh_unwind_461170_7
public _eh_handler_461170
.text segment byte public use32 'CODE'
_eh_unwind_461170_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_461170_2:
mov eax, dword ptr [ebp - 0154h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_461170_1:
mov eax, dword ptr [ebp - 0154h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_461170_3:
mov eax, dword ptr [ebp - 0154h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_461170_4:
mov eax, dword ptr [ebp - 013Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_461170_5:
mov eax, dword ptr [ebp - 013Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_461170_6:
mov eax, dword ptr [ebp - 013Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_461170_7:
lea ecx, [ebp - 084h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_461170:
mov eax, offset _eh_funcinfo_461170
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
