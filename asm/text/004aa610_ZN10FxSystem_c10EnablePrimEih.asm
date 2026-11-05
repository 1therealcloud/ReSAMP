.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8FxPrim_c6EnableEh:near
public _ZN10FxSystem_c10EnablePrimEih
.text segment byte public use32 'CODE'
_ZN10FxSystem_c10EnablePrimEih:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [ecx + 078h]
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + edx*4]
push eax
call near ptr _ZN8FxPrim_c6EnableEh
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
