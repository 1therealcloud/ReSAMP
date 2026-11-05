.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CTextC2Ev:near
extern _atexit:near
extern unknown_libname_203:near
public TextCtor
.text segment byte public use32 'CODE'
TextCtor:
mov ecx, offset TheText
call near ptr _ZN5CTextC2Ev
push offset unknown_libname_203
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
