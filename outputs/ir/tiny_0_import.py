# from tvm.script import ir as I
# from tvm.script import relax as R

@I.ir_module
class Module:
    @R.function
    def main(x: R.Tensor((1, 3, 16, 16), dtype="float32"), p_conv_weight: R.Tensor((8, 3, 3, 3), dtype="float32"), p_conv_bias: R.Tensor((8,), dtype="float32"), p_fc_weight: R.Tensor((4, 8), dtype="float32"), p_fc_bias: R.Tensor((4,), dtype="float32")) -> R.Tuple(R.Tensor((1, 4), dtype="float32")):
        R.func_attr({"num_input": 1})
        with R.dataflow():
            lv: R.Tensor((1, 8, 16, 16), dtype="float32") = R.nn.conv2d(x, p_conv_weight, strides=[1, 1], padding=[1, 1, 1, 1], dilation=[1, 1], groups=1, data_layout="NCHW", kernel_layout="OIHW", out_layout="NCHW", out_dtype="float32")
            lv1: R.Tensor((1, 8, 1, 1), dtype="float32") = R.reshape(p_conv_bias, R.shape([1, 8, 1, 1]))
            lv2: R.Tensor((1, 8, 16, 16), dtype="float32") = R.add(lv, lv1)
            lv3: R.Tensor((1, 8, 16, 16), dtype="float32") = R.nn.relu(lv2)
            lv4: R.Tensor((1, 8), dtype="float32") = R.mean(lv3, axis=[2, 3], keepdims=False)
            lv5: R.Tensor((8, 4), dtype="float32") = R.permute_dims(p_fc_weight, axes=[1, 0])
            lv6: R.Tensor((1, 4), dtype="float32") = R.matmul(lv4, lv5, out_dtype="float32")
            lv7: R.Tensor((1, 4), dtype="float32") = R.add(p_fc_bias, lv6)
            lv8: R.Tensor((1, 4), dtype="float32") = R.nn.gelu(lv7)
            gv: R.Tuple(R.Tensor((1, 4), dtype="float32")) = (lv8,)
            R.output(gv)
        return gv