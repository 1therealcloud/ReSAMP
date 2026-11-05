.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern cBuoyancy__ctor:near
extern mod_Buoyancy:byte
extern unknown_libname_205:near
public init_buoyancy
.text segment byte public use32 'CODE'
init_buoyancy:
mov ecx, offset mod_Buoyancy
call near ptr cBuoyancy__ctor
push offset unknown_libname_205
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
